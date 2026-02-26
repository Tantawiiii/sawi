import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/payments_statistics_response_model.dart';
import '../repository/payments_repository.dart';

part 'payments_statistics_state.dart';

class PaymentsStatisticsCubit extends Cubit<PaymentsStatisticsState> {
  final PaymentsRepository _repository;
  bool _hasLoaded = false;

  PaymentsStatisticsCubit({required PaymentsRepository repository})
    : _repository = repository,
      super(PaymentsStatisticsInitial());

  Future<void> getPaymentsStatistics({
    String lang = 'en',
    bool forceRefresh = false,
  }) async {
    if (_hasLoaded && !forceRefresh && state is PaymentsStatisticsSuccess) {
      return;
    }

    if (isClosed) return;

    emit(PaymentsStatisticsLoading());

    try {
      final response = await _repository.getPaymentsStatistics(lang: lang);

      if (isClosed) return;

      if (response.success) {
        _hasLoaded = true;
        emit(PaymentsStatisticsSuccess(items: response.data));
      } else {
        emit(PaymentsStatisticsError(message: response.message));
      }
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(PaymentsStatisticsUnauthorized(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(PaymentsStatisticsError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(PaymentsStatisticsError(message: errorMessage));
    }
  }
}
