part of 'login_cubit.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final LoginResponseModel loginResponse;

  LoginSuccess({required this.loginResponse});
}

class LoginRequires2FA extends LoginState {
  final LoginResponseModel loginResponse;

  LoginRequires2FA({required this.loginResponse});
}

class LoginError extends LoginState {
  final String message;

  LoginError({required this.message});
}

