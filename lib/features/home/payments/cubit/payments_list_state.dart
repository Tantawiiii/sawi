import '../../invoices/models/invoices_list_response_model.dart';
import '../models/payment_model.dart';

abstract class PaymentsListState {}

class PaymentsListInitial extends PaymentsListState {}

class PaymentsListLoading extends PaymentsListState {}

class PaymentsListSuccess extends PaymentsListState {
  final List<PaymentModel> payments;
  final PaginationModel pagination;

  PaymentsListSuccess({
    required this.payments,
    required this.pagination,
  });
}

class PaymentsListError extends PaymentsListState {
  final String message;

  PaymentsListError({required this.message});
}

class PaymentsListUnauthorized extends PaymentsListState {
  final String message;

  PaymentsListUnauthorized({required this.message});
}

