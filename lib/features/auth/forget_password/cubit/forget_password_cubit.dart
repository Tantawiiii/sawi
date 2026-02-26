import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../repository/forget_password_repository.dart';

part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  final ForgetPasswordRepository _repository;

  ForgetPasswordCubit({required ForgetPasswordRepository repository})
    : _repository = repository,
      super(ForgetPasswordInitial());

  Future<void> sendOtp({required String email, String lang = 'en'}) async {
    emit(ForgetPasswordLoading());
    try {
      final response = await _repository.sendOtp(email: email, lang: lang);

      // Check if status is success
      if (response['status'] == 'success' || response['message'] != null) {
        final message =
            response['message'] as String? ?? 'OTP sent successfully';
        emit(ForgetPasswordSuccess(message: message));
      } else {
        emit(ForgetPasswordError(message: 'Failed to send OTP'));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ForgetPasswordError(message: errorMessage));
    }
  }
}
