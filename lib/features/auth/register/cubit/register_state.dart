part of 'register_cubit.dart';

abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final RegisterResponseModel registerResponse;

  RegisterSuccess({required this.registerResponse});
}

class RegisterError extends RegisterState {
  final String message;
  final Map<String, List<String>>? fieldErrors;

  RegisterError({
    required this.message,
    this.fieldErrors,
  });
}

// States for fetching dropdown data
class CompanyTypesLoading extends RegisterState {}

class CompanyTypesLoaded extends RegisterState {
  final List<CompanyTypeModel> companyTypes;

  CompanyTypesLoaded({required this.companyTypes});
}

class CompanyTypesError extends RegisterState {
  final String message;

  CompanyTypesError({required this.message});
}

class CompanySizesLoading extends RegisterState {}

class CompanySizesLoaded extends RegisterState {
  final List<CompanySizeModel> companySizes;

  CompanySizesLoaded({required this.companySizes});
}

class CompanySizesError extends RegisterState {
  final String message;

  CompanySizesError({required this.message});
}

class RevenueRangesLoading extends RegisterState {}

class RevenueRangesLoaded extends RegisterState {
  final List<RevenueRangeModel> revenueRanges;

  RevenueRangesLoaded({required this.revenueRanges});
}

class RevenueRangesError extends RegisterState {
  final String message;

  RevenueRangesError({required this.message});
}

class CitiesLoading extends RegisterState {}

class CitiesLoaded extends RegisterState {
  final List<CityModel> cities;

  CitiesLoaded({required this.cities});
}

class CitiesError extends RegisterState {
  final String message;

  CitiesError({required this.message});
}

class BanksLoading extends RegisterState {}

class BanksLoaded extends RegisterState {
  final List<BankModel> banks;

  BanksLoaded({required this.banks});
}

class BanksError extends RegisterState {
  final String message;

  BanksError({required this.message});
}

class BusinessActivitiesLoading extends RegisterState {}

class BusinessActivitiesLoaded extends RegisterState {
  final List<BusinessActivityModel> businessActivities;

  BusinessActivitiesLoaded({required this.businessActivities});
}

class BusinessActivitiesError extends RegisterState {
  final String message;

  BusinessActivitiesError({required this.message});
}

