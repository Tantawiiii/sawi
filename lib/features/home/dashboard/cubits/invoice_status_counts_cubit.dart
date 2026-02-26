import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/invoice_status_counts_response_model.dart';
import '../repository/invoice_status_counts_repository.dart';

part 'invoice_status_counts_state.dart';

class InvoiceStatusCountsCubit extends Cubit<InvoiceStatusCountsState> {
  final InvoiceStatusCountsRepository _repository;
  bool _hasLoaded = false;

  InvoiceStatusCountsCubit(
      {required InvoiceStatusCountsRepository repository})
      : _repository = repository,
        super(InvoiceStatusCountsInitial());

  Future<void> getInvoiceStatusCounts(
      {bool forceRefresh = false, String lang = 'en'}) async {
    // Don't reload if already loaded and not forcing refresh
    if (_hasLoaded && !forceRefresh && state is InvoiceStatusCountsSuccess) {
      return;
    }

    // Check if cubit is closed before emitting
    if (isClosed) return;

    emit(InvoiceStatusCountsLoading());
    try {
      final response = await _repository.getInvoiceStatusCounts(lang: lang);

      if (isClosed) return;

      if (response.success) {
        _hasLoaded = true;
        emit(InvoiceStatusCountsSuccess(data: response.data));
      } else {
        if (!isClosed) {
          emit(InvoiceStatusCountsError(message: response.message));
        }
      }
    } on DioException catch (e) {
      if (isClosed) return;

      // Handle 401 Unauthorized - global handler will show dialog and navigate
      // We just emit the state for UI purposes (showing shimmer/error state)
      if (e.response?.statusCode == 401) {
        final errorMessage = e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        // Global handler already processed this, just emit state for UI
        if (!isClosed) {
          emit(InvoiceStatusCountsUnauthorized(message: errorMessage));
        }
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        if (!isClosed) {
          emit(InvoiceStatusCountsError(message: errorMessage));
        }
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed) {
        emit(InvoiceStatusCountsError(message: errorMessage));
      }
    }
  }
}

