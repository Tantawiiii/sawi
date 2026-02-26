import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/api_client_model.dart';
import '../models/clients_list_response_model.dart';
import '../repository/clients_repository.dart';

part 'clients_state.dart';

class ClientsCubit extends Cubit<ClientsState> {
  final ClientsRepository _repository;
  bool _hasCachedData = false;

  ClientsCubit({required ClientsRepository repository})
      : _repository = repository,
        super(ClientsInitial());

  Future<void> getClients({
    String lang = 'ar',
    int? page,
    int perPage = 10,
    String? email,
    String? companyName,
    String? clientUniqueNumber,
    String? phone,
    String? taxNumber,
    String? clientName,
    bool forceRefresh = false,
  }) async {
    if (isClosed) return;

    // Only show loading if we don't have cached data or it's a forced refresh
    // If we have cached data and it's not a forced refresh, keep showing the cached data
    final currentState = state;
    if (!_hasCachedData || forceRefresh) {
      emit(ClientsLoading());
    } else if (currentState is ClientsSuccess) {
      // Keep showing cached data while loading in background
      // Don't emit loading state
    }
    try {
      final response = await _repository.getClients(
        lang: lang,
        page: page,
        perPage: perPage,
        email: email,
        companyName: companyName,
        clientUniqueNumber: clientUniqueNumber,
        phone: phone,
        taxNumber: taxNumber,
        clientName: clientName,
      );

      if (isClosed) return;

      if (response.success) {
        _hasCachedData = true;
        emit(ClientsSuccess(
          clients: response.data,
          pagination: response.pagination,
        ));
      } else {
        if (!isClosed) {
          emit(ClientsError(message: response.message));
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
          emit(ClientsError(message: errorMessage));
        }
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        if (!isClosed) {
          emit(ClientsError(message: errorMessage));
        }
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed) {
        emit(ClientsError(message: errorMessage));
      }
    }
  }

  Future<void> createClient({
    required String lang,
    required dynamic data, // Can be FormData or Map
  }) async {
    if (isClosed) return;

    emit(ClientsCreating());
    try {
      final response = await _repository.createClient(
        lang: lang,
        data: data,
      );

      if (isClosed) return;

      emit(ClientsCreateSuccess(clientData: response));
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(ClientsCreateError(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(ClientsCreateError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ClientsCreateError(message: errorMessage));
    }
  }
}

