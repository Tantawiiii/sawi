import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/client_details_model.dart';
import '../repository/client_details_repository.dart';

part 'client_details_state.dart';

class ClientDetailsCubit extends Cubit<ClientDetailsState> {
  final ClientDetailsRepository _repository;

  ClientDetailsCubit({required ClientDetailsRepository repository})
      : _repository = repository,
        super(ClientDetailsInitial());

  Future<void> getClientDetails(int clientId) async {
    if (isClosed) return;

    emit(ClientDetailsLoading());
    try {
      final client = await _repository.getClientDetails(clientId);

      if (isClosed) return;

      emit(ClientDetailsSuccess(client: client));
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(ClientDetailsError(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(ClientDetailsError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ClientDetailsError(message: errorMessage));
    }
  }

  Future<void> updateClient({
    required int clientId,
    required String lang,
    required dynamic data,
  }) async {
    if (isClosed) return;

    emit(ClientDetailsUpdating());
    try {
      final client = await _repository.updateClient(
        clientId: clientId,
        lang: lang,
        data: data,
      );

      if (isClosed) return;

      emit(ClientDetailsUpdateSuccess(client: client));
      // Refresh client details after update
      await getClientDetails(clientId);
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(ClientDetailsUpdateError(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(ClientDetailsUpdateError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ClientDetailsUpdateError(message: errorMessage));
    }
  }

  Future<void> deleteClient({
    required int clientId,
    required String lang,
  }) async {
    if (isClosed) return;

    emit(ClientDetailsDeleting());
    try {
      await _repository.deleteClient(
        clientId: clientId,
        lang: lang,
      );

      if (isClosed) return;

      emit(ClientDetailsDeleteSuccess());
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(ClientDetailsDeleteError(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(ClientDetailsDeleteError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ClientDetailsDeleteError(message: errorMessage));
    }
  }
}

