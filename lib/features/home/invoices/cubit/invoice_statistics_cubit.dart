import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/invoice_statistics_model.dart';
import '../repository/invoice_statistics_repository.dart';

part 'invoice_statistics_state.dart';

class InvoiceStatisticsCubit extends Cubit<InvoiceStatisticsState> {
  final InvoiceStatisticsRepository _repository;
  bool _hasLoaded = false;

  InvoiceStatisticsCubit({required InvoiceStatisticsRepository repository})
    : _repository = repository,
      super(InvoiceStatisticsInitial());

  Future<void> getInvoiceStatistics({bool forceRefresh = false}) async {
    // Don't reload if already loaded and not forcing refresh
    if (_hasLoaded && !forceRefresh && state is InvoiceStatisticsSuccess) {
      return;
    }
    
    // Check if cubit is closed before emitting
    if (isClosed) return;
    
    emit(InvoiceStatisticsLoading());
    try {
      final response = await _repository.getInvoiceStatistics();

      if (isClosed) return;
      
      if (response.success) {
        _hasLoaded = true;
        emit(InvoiceStatisticsSuccess(statistics: response));
      } else {
        if (!isClosed) {
          emit(InvoiceStatisticsError(message: response.message));
        }
      }
    } on DioException catch (e) {
      if (isClosed) return;
      
      // Handle 401 Unauthorized - global handler will show dialog and navigate
      // We just emit the state for UI purposes (showing shimmer/error state)
      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        // Global handler already processed this, just emit state for UI
        if (!isClosed) {
          emit(InvoiceStatisticsUnauthorized(message: errorMessage));
        }
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        if (!isClosed) {
          emit(InvoiceStatisticsError(message: errorMessage));
        }
      }
    } catch (e) {
      if (isClosed) return;
      
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed) {
        emit(InvoiceStatisticsError(message: errorMessage));
      }
    }
  }
}
