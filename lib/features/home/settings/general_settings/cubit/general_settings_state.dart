part of 'general_settings_cubit.dart';

abstract class GeneralSettingsState {}

class GeneralSettingsInitial extends GeneralSettingsState {}

class GeneralSettingsLoading extends GeneralSettingsState {}

class GeneralSettingsLoaded extends GeneralSettingsState {
  final CompanyProfileModel profile;
  final List<CityItem> cities;

  GeneralSettingsLoaded({required this.profile, required this.cities});
}

class GeneralSettingsSaving extends GeneralSettingsState {}

class GeneralSettingsUpdateSuccess extends GeneralSettingsState {
  final CompanyProfileModel profile;

  GeneralSettingsUpdateSuccess({required this.profile});
}

class GeneralSettingsError extends GeneralSettingsState {
  final String message;

  GeneralSettingsError({required this.message});
}
