part of 'product_settings_cubit.dart';

abstract class ProductSettingsState {}

class ProductSettingsInitial extends ProductSettingsState {}

class ProductSettingsLoading extends ProductSettingsState {}

class ProductSettingsSuccess extends ProductSettingsState {
  final ProductSettingsModel settings;

  ProductSettingsSuccess({required this.settings});
}

class ProductSettingsError extends ProductSettingsState {
  final String message;

  ProductSettingsError({required this.message});
}


