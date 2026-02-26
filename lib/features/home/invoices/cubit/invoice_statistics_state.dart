part of 'invoice_statistics_cubit.dart';

abstract class InvoiceStatisticsState {}

class InvoiceStatisticsInitial extends InvoiceStatisticsState {}

class InvoiceStatisticsLoading extends InvoiceStatisticsState {}

class InvoiceStatisticsSuccess extends InvoiceStatisticsState {
  final InvoiceStatisticsModel statistics;

  InvoiceStatisticsSuccess({required this.statistics});
}

class InvoiceStatisticsError extends InvoiceStatisticsState {
  final String message;

  InvoiceStatisticsError({required this.message});
}

class InvoiceStatisticsUnauthorized extends InvoiceStatisticsState {
  final String message;

  InvoiceStatisticsUnauthorized({required this.message});
}
