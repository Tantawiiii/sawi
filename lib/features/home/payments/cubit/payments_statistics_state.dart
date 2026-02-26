part of 'payments_statistics_cubit.dart';

abstract class PaymentsStatisticsState {}

class PaymentsStatisticsInitial extends PaymentsStatisticsState {}

class PaymentsStatisticsLoading extends PaymentsStatisticsState {}

class PaymentsStatisticsSuccess extends PaymentsStatisticsState {
  final List<PaymentStatisticsItem> items;

  PaymentsStatisticsSuccess({required this.items});
}

class PaymentsStatisticsError extends PaymentsStatisticsState {
  final String message;

  PaymentsStatisticsError({required this.message});
}

class PaymentsStatisticsUnauthorized extends PaymentsStatisticsState {
  final String message;

  PaymentsStatisticsUnauthorized({required this.message});
}
