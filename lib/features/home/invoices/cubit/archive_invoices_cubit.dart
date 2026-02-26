import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/invoice_model.dart';
import '../models/invoices_list_response_model.dart';
import '../repository/invoices_repository.dart';

part 'archive_invoices_state.dart';

class ArchiveInvoicesCubit extends Cubit<ArchiveInvoicesState> {
  final InvoicesRepository _repository;

  ArchiveInvoicesCubit({required InvoicesRepository repository})
      : _repository = repository,
        super(ArchiveInvoicesInitial());

  Future<void> getArchiveInvoices({
    String lang = 'en',
    int? page,
    int perPage = 10,
  }) async {
    emit(ArchiveInvoicesLoading());
    try {
      final response = await _repository.getArchiveInvoices(
        lang: lang,
        page: page,
        perPage: perPage,
      );

      if (response.success) {
        emit(
          ArchiveInvoicesSuccess(
            invoices: response.data,
            pagination: response.pagination,
          ),
        );
      } else {
        emit(ArchiveInvoicesError(message: response.message));
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(ArchiveInvoicesUnauthorized(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(ArchiveInvoicesError(message: errorMessage));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ArchiveInvoicesError(message: errorMessage));
    }
  }
}

