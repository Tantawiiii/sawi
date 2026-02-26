import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/login_response_model.dart';
import '../repository/login_repository.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginAuthRepository _authRepository;

  LoginCubit({required LoginAuthRepository authRepository})
      : _authRepository = authRepository,
        super(LoginInitial());

  Future<void> login({
    required String email,
    required String password,
    String lang = 'en',
  }) async {
    emit(LoginLoading());
    try {
      final response = await _authRepository.login(
        email: email,
        password: password,
        lang: lang,
      );

      if (response.success) {
        if (response.data.companyUser.twoFactorAuthentication) {
          emit(LoginRequires2FA(loginResponse: response));
        } else {
          emit(LoginSuccess(loginResponse: response));
        }
      } else {
        emit(LoginError(message: response.message));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(LoginError(message: errorMessage));
    }
  }
}

