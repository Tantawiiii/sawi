class PaymentStatisticsItem {
  final String status;
  final int paymentsCount;
  final double totalAmountDue;
  final double totalAmountRemaining;

  PaymentStatisticsItem({
    required this.status,
    required this.paymentsCount,
    required this.totalAmountDue,
    required this.totalAmountRemaining,
  });

  factory PaymentStatisticsItem.fromJson(Map<String, dynamic> json) {
    double _toDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      if (value is String) {
        return double.tryParse(value) ?? 0.0;
      }
      return 0.0;
    }

    return PaymentStatisticsItem(
      status: json['status'] as String? ?? '',
      paymentsCount: json['payments_count'] as int? ?? 0,
      totalAmountDue: _toDouble(json['total_amount_due']),
      totalAmountRemaining: _toDouble(json['total_amount_remaining']),
    );
  }
}

class PaymentsStatisticsResponseModel {
  final bool success;
  final String message;
  final List<PaymentStatisticsItem> data;

  PaymentsStatisticsResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory PaymentsStatisticsResponseModel.fromJson(Map<String, dynamic> json) {
    return PaymentsStatisticsResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map(
                (e) =>
                    PaymentStatisticsItem.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }
}
