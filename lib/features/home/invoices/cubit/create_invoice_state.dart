part of 'create_invoice_cubit.dart';

abstract class CreateInvoiceState {}

class CreateInvoiceInitial extends CreateInvoiceState {}

class CreateInvoiceLoading extends CreateInvoiceState {}

class CreateInvoiceSuccess extends CreateInvoiceState {
  final InvoiceModel invoice;

  CreateInvoiceSuccess({required this.invoice});
}

class CreateInvoiceError extends CreateInvoiceState {
  final String message;

  CreateInvoiceError({required this.message});
}

