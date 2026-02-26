import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/client_details_model.dart';
import '../repository/client_details_repository.dart';

part 'edit_client_state.dart';


class EditClientCubit extends Cubit<EditClientState> {
  final ClientDetailsRepository _repository;

  EditClientCubit({required ClientDetailsRepository repository})
      : _repository = repository,
        super(EditClientInitial());

  Future<void> getClient(int clientId) async {
    if (isClosed) return;

    emit(EditClientLoading());
    try {
      final client = await _repository.getClientDetails(clientId, lang: '');

      if (isClosed) return;

      emit(EditClientLoadSuccess(client: client));
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(EditClientLoadError(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(EditClientLoadError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(EditClientLoadError(message: errorMessage));
    }
  }

  Future<void> updateClient({
    required int clientId,
    required dynamic data,
  }) async {
    if (isClosed) return;

    emit(EditClientUpdating());
    try {
      final client = await _repository.updateClient(
        clientId: clientId,
        lang: '',
        data: data,
      );

      if (isClosed) return;

      emit(EditClientUpdateSuccess(client: client));
      await getClient(clientId);
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(EditClientUpdateError(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(EditClientUpdateError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(EditClientUpdateError(message: errorMessage));
    }
  }
}
