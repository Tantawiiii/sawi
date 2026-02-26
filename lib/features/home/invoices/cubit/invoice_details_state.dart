part of 'invoice_details_cubit.dart';

abstract class InvoiceDetailsState {}

class InvoiceDetailsInitial extends InvoiceDetailsState {}

class InvoiceDetailsLoading extends InvoiceDetailsState {}

class InvoiceDetailsSuccess extends InvoiceDetailsState {
  final InvoiceDetailsModel invoice;

  InvoiceDetailsSuccess({required this.invoice});
}

class InvoiceDetailsError extends InvoiceDetailsState {
  final String message;

  InvoiceDetailsError({required this.message});
}

class InvoiceDetailsUpdating extends InvoiceDetailsState {}

class InvoiceDetailsUpdateSuccess extends InvoiceDetailsState {}

class InvoiceDetailsUpdateError extends InvoiceDetailsState {
  final String message;

  InvoiceDetailsUpdateError({required this.message});
}

class InvoiceDetailsDeleting extends InvoiceDetailsState {}

class InvoiceDetailsDeleteSuccess extends InvoiceDetailsState {}

class InvoiceDetailsDeleteError extends InvoiceDetailsState {
  final String message;

  InvoiceDetailsDeleteError({required this.message});
}

