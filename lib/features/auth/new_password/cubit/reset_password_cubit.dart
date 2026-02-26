import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../repository/reset_password_repository.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final ResetPasswordRepository _repository;

  ResetPasswordCubit({required ResetPasswordRepository repository})
      : _repository = repository,
        super(ResetPasswordInitial());

  Future<void> resetPassword({
    required String email,
    required String otp,
    required String password,
    required String passwordConfirmation,
  }) async {
    emit(ResetPasswordLoading());
    try {
      final response = await _repository.resetPassword(
        email: email,
        otp: otp,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      // Check if response indicates success
      if (response['status'] == 'success' || 
          (response['message'] != null && !response.containsKey('errors'))) {
        final message = response['message'] as String? ?? 'Password reset successfully';
        emit(ResetPasswordSuccess(message: message));
      } else {
        emit(ResetPasswordError(message: 'Failed to reset password'));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ResetPasswordError(message: errorMessage));
    }
  }
}

