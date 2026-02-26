part of 'archive_payments_cubit.dart';

abstract class ArchivePaymentsState {}

class ArchivePaymentsInitial extends ArchivePaymentsState {}

class ArchivePaymentsLoading extends ArchivePaymentsState {}

class ArchivePaymentsSuccess extends ArchivePaymentsState {
  final List<PaymentModel> payments;
  final PaginationModel pagination;

  ArchivePaymentsSuccess({
    required this.payments,
    required this.pagination,
  });
}

class ArchivePaymentsError extends ArchivePaymentsState {
  final String message;

  ArchivePaymentsError({required this.message});
}

class ArchivePaymentsUnauthorized extends ArchivePaymentsState {
  final String message;

  ArchivePaymentsUnauthorized({required this.message});
}
