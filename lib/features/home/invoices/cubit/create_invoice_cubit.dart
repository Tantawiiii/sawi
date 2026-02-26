import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/create_invoice_request_model.dart';
import '../models/invoice_model.dart';
import '../repository/create_invoice_repository.dart';

part 'create_invoice_state.dart';

class CreateInvoiceCubit extends Cubit<CreateInvoiceState> {
  final CreateInvoiceRepository _repository;

  CreateInvoiceCubit({required CreateInvoiceRepository repository})
      : _repository = repository,
        super(CreateInvoiceInitial());

  Future<void> createInvoice(CreateInvoiceRequestModel request) async {
    if (isClosed) return;
    
    emit(CreateInvoiceLoading());
    try {
      final invoice = await _repository.createInvoice(request);
      
      if (isClosed) return;
      
      emit(CreateInvoiceSuccess(invoice: invoice));
    } on DioException catch (e) {
      if (isClosed) return;
      
      // Handle 401 Unauthorized - global handler will show dialog and navigate
      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(CreateInvoiceError(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(CreateInvoiceError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;
      
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(CreateInvoiceError(message: errorMessage));
    }
  }
}

