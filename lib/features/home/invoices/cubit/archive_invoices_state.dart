part of 'archive_invoices_cubit.dart';

abstract class ArchiveInvoicesState {}

class ArchiveInvoicesInitial extends ArchiveInvoicesState {}

class ArchiveInvoicesLoading extends ArchiveInvoicesState {}

class ArchiveInvoicesSuccess extends ArchiveInvoicesState {
  final List<InvoiceModel> invoices;
  final PaginationModel pagination;

  ArchiveInvoicesSuccess({
    required this.invoices,
    required this.pagination,
  });
}

class ArchiveInvoicesError extends ArchiveInvoicesState {
  final String message;

  ArchiveInvoicesError({required this.message});
}

class ArchiveInvoicesUnauthorized extends ArchiveInvoicesState {
  final String message;

  ArchiveInvoicesUnauthorized({required this.message});
}

