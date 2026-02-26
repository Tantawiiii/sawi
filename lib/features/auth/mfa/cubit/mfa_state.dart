part of 'mfa_cubit.dart';

abstract class MfaState {}

class MfaInitial extends MfaState {}

class MfaLoading extends MfaState {}

class MfaSuccess extends MfaState {
  final LoginResponseModel loginResponse;

  MfaSuccess({required this.loginResponse});
}

class MfaError extends MfaState {
  final String message;

  MfaError({required this.message});
}

