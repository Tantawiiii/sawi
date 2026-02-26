part of 'company_profile_cubit.dart';

abstract class CompanyProfileState {}

class CompanyProfileInitial extends CompanyProfileState {}

class CompanyProfileLoading extends CompanyProfileState {}

class CompanyProfileSuccess extends CompanyProfileState {
  final CompanyProfileModel profile;

  CompanyProfileSuccess({required this.profile});
}

class CompanyProfileError extends CompanyProfileState {
  final String message;

  CompanyProfileError({required this.message});
}

