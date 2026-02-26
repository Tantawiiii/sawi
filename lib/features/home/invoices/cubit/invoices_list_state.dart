part of 'invoices_list_cubit.dart';

abstract class InvoicesListState {}

class InvoicesListInitial extends InvoicesListState {}

class InvoicesListLoading extends InvoicesListState {}

class InvoicesListSuccess extends InvoicesListState {
  final List<InvoiceModel> invoices;
  final PaginationModel pagination;

  InvoicesListSuccess({
    required this.invoices,
    required this.pagination,
  });
}

class InvoicesListError extends InvoicesListState {
  final String message;

  InvoicesListError({required this.message});
}

class InvoicesListUnauthorized extends InvoicesListState {
  final String message;

  InvoicesListUnauthorized({required this.message});
}

