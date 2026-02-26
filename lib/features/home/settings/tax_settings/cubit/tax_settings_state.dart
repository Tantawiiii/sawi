part of 'tax_settings_cubit.dart';

abstract class TaxSettingsState {}

class TaxSettingsInitial extends TaxSettingsState {}

class TaxSettingsLoading extends TaxSettingsState {}

class TaxSettingsSuccess extends TaxSettingsState {
  final List<TaxSetting> taxes;
  final TaxSettingsPagination? pagination;
  final int currentPage;
  final int perPage;

  TaxSettingsSuccess({
    required this.taxes,
    required this.pagination,
    required this.currentPage,
    required this.perPage,
  });
}

class TaxSettingsError extends TaxSettingsState {
  final String message;

  TaxSettingsError({required this.message});
}


