part of 'invoice_settings_cubit.dart';

abstract class InvoiceSettingsState {}

class InvoiceSettingsInitial extends InvoiceSettingsState {}

class InvoiceSettingsLoading extends InvoiceSettingsState {}

class InvoiceSettingsSuccess extends InvoiceSettingsState {
  final InvoiceSettingsModel settings;

  InvoiceSettingsSuccess({required this.settings});
}

class InvoiceSettingsError extends InvoiceSettingsState {
  final String message;

  InvoiceSettingsError({required this.message});
}

