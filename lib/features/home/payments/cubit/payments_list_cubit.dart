import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../repository/payments_repository.dart';
import 'payments_list_state.dart';

class PaymentsListCubit extends Cubit<PaymentsListState> {
  final PaymentsRepository _repository;
  bool _hasLoaded = false;
  Map<String, dynamic>? _lastParams;

  PaymentsListCubit({required PaymentsRepository repository})
      : _repository = repository,
        super(PaymentsListInitial());

  Future<void> getPayments({
    String lang = 'en',
    int? page,
    int perPage = 10,
    String? invoiceReference,
    String? clientSearch,
    String? status,
    double? minValue,
    double? maxValue,
    DateTime? dateFrom,
    DateTime? dateTo,
    bool forceRefresh = false,
  }) async {
    final currentParams = {
      'page': page,
      'perPage': perPage,
      'invoiceReference': invoiceReference,
      'clientSearch': clientSearch,
      'status': status,
      'minValue': minValue,
      'maxValue': maxValue,
      'dateFrom': dateFrom?.millisecondsSinceEpoch,
      'dateTo': dateTo?.millisecondsSinceEpoch,
    };

    if (_hasLoaded &&
        !forceRefresh &&
        state is PaymentsListSuccess &&
        _mapsEqual(_lastParams, currentParams)) {
      return;
    }

    _lastParams = currentParams;

    if (isClosed) return;

    emit(PaymentsListLoading());
    try {
      final response = await _repository.getPayments(
        lang: lang,
        page: page,
        perPage: perPage,
        invoiceReference: invoiceReference,
        clientSearch: clientSearch,
        status: status,
        minValue: minValue,
        maxValue: maxValue,
        dateFrom: dateFrom,
        dateTo: dateTo,
      );

      if (isClosed) return;

      if (response.success) {
        _hasLoaded = true;
        if (!isClosed) {
          emit(PaymentsListSuccess(
            payments: response.data,
            pagination: response.pagination,
          ));
        }
      } else {
        if (!isClosed) {
          emit(PaymentsListError(message: response.message));
        }
      }
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        if (!isClosed) {
          emit(PaymentsListUnauthorized(message: errorMessage));
        }
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        if (!isClosed) {
          emit(PaymentsListError(message: errorMessage));
        }
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed) {
        emit(PaymentsListError(message: errorMessage));
      }
    }
  }

  bool _mapsEqual(Map<String, dynamic>? map1, Map<String, dynamic>? map2) {
    if (map1 == null && map2 == null) return true;
    if (map1 == null || map2 == null) return false;
    if (map1.length != map2.length) return false;

    for (var key in map1.keys) {
      if (map1[key] != map2[key]) return false;
    }
    return true;
  }
}

