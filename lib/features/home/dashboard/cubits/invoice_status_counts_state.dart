part of 'invoice_status_counts_cubit.dart';

abstract class InvoiceStatusCountsState {}

class InvoiceStatusCountsInitial extends InvoiceStatusCountsState {}

class InvoiceStatusCountsLoading extends InvoiceStatusCountsState {}

class InvoiceStatusCountsSuccess extends InvoiceStatusCountsState {
  final InvoiceStatusCountsData data;

  InvoiceStatusCountsSuccess({required this.data});
}

class InvoiceStatusCountsError extends InvoiceStatusCountsState {
  final String message;

  InvoiceStatusCountsError({required this.message});
}

class InvoiceStatusCountsUnauthorized extends InvoiceStatusCountsState {
  final String message;

  InvoiceStatusCountsUnauthorized({required this.message});
}

