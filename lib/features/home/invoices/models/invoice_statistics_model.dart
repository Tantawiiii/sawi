class InvoiceStatisticsModel {
  final bool success;
  final String message;
  final InvoiceStatisticsData data;

  InvoiceStatisticsModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory InvoiceStatisticsModel.fromJson(Map<String, dynamic> json) {
    return InvoiceStatisticsModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: InvoiceStatisticsData.fromJson(
        json['data'] as Map<String, dynamic>,
      ),
    );
  }
}

class InvoiceStatisticsData {
  final InvoiceStatusStats paid;
  final InvoiceStatusStats pending;
  final InvoiceStatusStats draft;
  final PartiallyPaidStats partially;

  InvoiceStatisticsData({
    required this.paid,
    required this.pending,
    required this.draft,
    required this.partially,
  });

  factory InvoiceStatisticsData.fromJson(Map<String, dynamic> json) {
    return InvoiceStatisticsData(
      paid: InvoiceStatusStats.fromJson(
        json['paid'] as Map<String, dynamic>,
      ),
      pending: InvoiceStatusStats.fromJson(
        json['pending'] as Map<String, dynamic>,
      ),
      draft: InvoiceStatusStats.fromJson(
        json['draft'] as Map<String, dynamic>,
      ),
      partially: PartiallyPaidStats.fromJson(
        json['partially'] as Map<String, dynamic>,
      ),
    );
  }
}

class InvoiceStatusStats {
  final int count;
  final double totalAmount;

  InvoiceStatusStats({
    required this.count,
    required this.totalAmount,
  });

  factory InvoiceStatusStats.fromJson(Map<String, dynamic> json) {
    return InvoiceStatusStats(
      count: json['count'] as int? ?? 0,
      totalAmount: _parseAmount(json['total_amount']),
    );
  }

  static double _parseAmount(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }
}

class PartiallyPaidStats {
  final int count;
  final double totalAmount;
  final double totalPaid;
  final double totalRemaining;

  PartiallyPaidStats({
    required this.count,
    required this.totalAmount,
    required this.totalPaid,
    required this.totalRemaining,
  });

  factory PartiallyPaidStats.fromJson(Map<String, dynamic> json) {
    return PartiallyPaidStats(
      count: json['count'] as int? ?? 0,
      totalAmount: _parseAmount(json['total_amount']),
      totalPaid: _parseAmount(json['total_paid']),
      totalRemaining: _parseAmount(json['total_remaining']),
    );
  }

  static double _parseAmount(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }
}

