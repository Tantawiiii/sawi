import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/payment_model.dart';
import '../repository/payments_repository.dart';
import '../../invoices/models/invoices_list_response_model.dart';

part 'archive_payments_state.dart';

class ArchivePaymentsCubit extends Cubit<ArchivePaymentsState> {
  final PaymentsRepository _repository;

  ArchivePaymentsCubit({required PaymentsRepository repository})
      : _repository = repository,
        super(ArchivePaymentsInitial());

  Future<void> getArchivePayments({
    String lang = 'en',
    int? page,
    int perPage = 10,
  }) async {
    emit(ArchivePaymentsLoading());
    try {
      final response = await _repository.getArchivePayments(
        lang: lang,
        page: page,
        perPage: perPage,
      );

      if (response.success) {
        emit(
          ArchivePaymentsSuccess(
            payments: response.data,
            pagination: response.pagination,
          ),
        );
      } else {
        emit(ArchivePaymentsError(message: response.message));
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(ArchivePaymentsUnauthorized(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(ArchivePaymentsError(message: errorMessage));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ArchivePaymentsError(message: errorMessage));
    }
  }
}
