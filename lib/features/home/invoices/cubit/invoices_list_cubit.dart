import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/invoice_model.dart';
import '../models/invoices_list_response_model.dart';
import '../repository/invoices_repository.dart';

part 'invoices_list_state.dart';

class InvoicesListCubit extends Cubit<InvoicesListState> {
  final InvoicesRepository _repository;
  bool _hasLoaded = false;
  Map<String, dynamic>? _lastParams;

  InvoicesListCubit({required InvoicesRepository repository})
    : _repository = repository,
      super(InvoicesListInitial());

  Future<void> getInvoices({
    String lang = 'en',
    int? page,
    int perPage = 10,
    String? invoiceReference,
    String? clientName,
    String? status,
    double? minValue,
    double? maxValue,
    DateTime? fromDate,
    DateTime? toDate,
    bool forceRefresh = false,
  }) async {
    // Create params map for comparison
    final currentParams = {
      'page': page,
      'perPage': perPage,
      'invoiceReference': invoiceReference,
      'clientName': clientName,
      'status': status,
      'minValue': minValue,
      'maxValue': maxValue,
      'fromDate': fromDate?.millisecondsSinceEpoch,
      'toDate': toDate?.millisecondsSinceEpoch,
    };

    // Don't reload if already loaded with same params and not forcing refresh
    if (_hasLoaded && 
        !forceRefresh && 
        state is InvoicesListSuccess &&
        _mapsEqual(_lastParams, currentParams)) {
      return;
    }

    _lastParams = currentParams;
    
    // Check if cubit is closed before emitting
    if (isClosed) return;
    
    emit(InvoicesListLoading());
    try {
      final response = await _repository.getInvoices(
        lang: lang,
        page: page,
        perPage: perPage,
        invoiceReference: invoiceReference,
        clientName: clientName,
        status: status,
        minValue: minValue,
        maxValue: maxValue,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (isClosed) return;

      if (response.success) {
        _hasLoaded = true;
        if (!isClosed) {
          emit(InvoicesListSuccess(
            invoices: response.data,
            pagination: response.pagination,
          ));
        }
      } else {
        if (!isClosed) {
          emit(InvoicesListError(message: response.message));
        }
      }
    } on DioException catch (e) {
      if (isClosed) return;
      
      // Handle 401 Unauthorized - global handler will show dialog and navigate
      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        if (!isClosed) {
          emit(InvoicesListUnauthorized(message: errorMessage));
        }
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        if (!isClosed) {
          emit(InvoicesListError(message: errorMessage));
        }
      }
    } catch (e) {
      if (isClosed) return;
      
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed) {
        emit(InvoicesListError(message: errorMessage));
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

