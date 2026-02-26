import '../models/payment_model.dart';

abstract class PaymentDetailsState {}

class PaymentDetailsInitial extends PaymentDetailsState {}

class PaymentDetailsLoading extends PaymentDetailsState {}

class PaymentDetailsSuccess extends PaymentDetailsState {
  final PaymentModel payment;

  PaymentDetailsSuccess({required this.payment});
}

class PaymentDetailsError extends PaymentDetailsState {
  final String message;

  PaymentDetailsError({required this.message});
}

class PaymentDetailsUnauthorized extends PaymentDetailsState {
  final String message;

  PaymentDetailsUnauthorized({required this.message});
}

class PaymentStatusUpdating extends PaymentDetailsState {
  final PaymentModel payment;

  PaymentStatusUpdating({required this.payment});
}

class PaymentStatusUpdated extends PaymentDetailsState {
  final PaymentModel payment;

  PaymentStatusUpdated({required this.payment});
}

class PaymentStatusUpdateError extends PaymentDetailsState {
  final String message;
  final PaymentModel payment;

  PaymentStatusUpdateError({required this.message, required this.payment});
}

class PaymentTransactionAdding extends PaymentDetailsState {
  final PaymentModel payment;

  PaymentTransactionAdding({required this.payment});
}

class PaymentTransactionAdded extends PaymentDetailsState {
  final PaymentModel payment;

  PaymentTransactionAdded({required this.payment});
}

class PaymentTransactionDeleting extends PaymentDetailsState {
  final PaymentModel payment;
  final int transactionId;

  PaymentTransactionDeleting({
    required this.payment,
    required this.transactionId,
  });
}

class PaymentTransactionDeleted extends PaymentDetailsState {
  final PaymentModel payment;

  PaymentTransactionDeleted({required this.payment});
}

class PaymentTransactionError extends PaymentDetailsState {
  final String message;
  final PaymentModel payment;

  PaymentTransactionError({
    required this.message,
    required this.payment,
  });
}
