import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/invoice_details_model.dart';
import '../repository/invoice_details_repository.dart';

part 'invoice_details_state.dart';

class InvoiceDetailsCubit extends Cubit<InvoiceDetailsState> {
  final InvoiceDetailsRepository _repository;

  InvoiceDetailsCubit({required InvoiceDetailsRepository repository})
    : _repository = repository,
      super(InvoiceDetailsInitial());

  Future<void> getInvoiceDetails(int invoiceId) async {
    if (isClosed) return;
    emit(InvoiceDetailsLoading());
    try {
      final invoice = await _repository.getInvoiceDetails(invoiceId);
      if (isClosed) return;
      emit(InvoiceDetailsSuccess(invoice: invoice));
    } on DioException catch (e) {
      if (isClosed) return;
      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(InvoiceDetailsError(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(InvoiceDetailsError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(InvoiceDetailsError(message: errorMessage));
    }
  }

  Future<void> updateInvoice({
    required int invoiceId,
    required Map<String, dynamic> data,
  }) async {
    if (isClosed) return;
    emit(InvoiceDetailsUpdating());
    try {
      await _repository.updateInvoice(invoiceId: invoiceId, data: data);
      if (isClosed) return;
      emit(InvoiceDetailsUpdateSuccess());
      // Refresh invoice details after update
      await getInvoiceDetails(invoiceId);
    } on DioException catch (e) {
      if (isClosed) return;
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(InvoiceDetailsUpdateError(message: errorMessage));
    } catch (e) {
      if (isClosed) return;
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(InvoiceDetailsUpdateError(message: errorMessage));
    }
  }

  Future<void> deleteInvoice({required int invoiceId}) async {
    if (isClosed) return;
    emit(InvoiceDetailsDeleting());
    try {
      await _repository.deleteInvoice(invoiceId: invoiceId);
      if (isClosed) return;
      emit(InvoiceDetailsDeleteSuccess());
    } on DioException catch (e) {
      if (isClosed) return;
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(InvoiceDetailsDeleteError(message: errorMessage));
    } catch (e) {
      if (isClosed) return;
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(InvoiceDetailsDeleteError(message: errorMessage));
    }
  }
}
