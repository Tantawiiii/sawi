import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../../login/models/login_response_model.dart';
import '../repository/mfa_repository.dart';

part 'mfa_state.dart';

class MfaCubit extends Cubit<MfaState> {
  final MfaRepository _mfaRepository;

  MfaCubit({required MfaRepository mfaRepository})
      : _mfaRepository = mfaRepository,
        super(MfaInitial());

  Future<void> verify2FA({
    required String code,
  }) async {
    emit(MfaLoading());
    try {
      final response = await _mfaRepository.verify2FA(code: code);

      if (response.success) {
        emit(MfaSuccess(loginResponse: response));
      } else {
        emit(MfaError(message: response.message));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(MfaError(message: errorMessage));
    }
  }
}

