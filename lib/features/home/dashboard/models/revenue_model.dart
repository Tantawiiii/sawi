class RevenueModel {
  final double totalRevenue;
  final double revenueIncrease;
  final String period; // e.g., "this month", "this year"
  final DateTime? lastUpdated;

  RevenueModel({
    required this.totalRevenue,
    required this.revenueIncrease,
    this.period = 'this month',
    this.lastUpdated,
  });

  // Factory constructor for JSON deserialization
  factory RevenueModel.fromJson(Map<String, dynamic> json) {
    return RevenueModel(
      totalRevenue: (json['total_revenue'] as num?)?.toDouble() ??
          (json['totalRevenue'] as num?)?.toDouble() ??
          0.0,
      revenueIncrease: (json['revenue_increase'] as num?)?.toDouble() ??
          (json['revenueIncrease'] as num?)?.toDouble() ??
          0.0,
      period: json['period'] as String? ?? 'this month',
      lastUpdated: json['last_updated'] != null
          ? DateTime.parse(json['last_updated'] as String)
          : json['lastUpdated'] != null
              ? DateTime.parse(json['lastUpdated'] as String)
              : null,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'total_revenue': totalRevenue,
      'revenue_increase': revenueIncrease,
      'period': period,
      if (lastUpdated != null) 'last_updated': lastUpdated!.toIso8601String(),
    };
  }

  // Copy with method for immutability
  RevenueModel copyWith({
    double? totalRevenue,
    double? revenueIncrease,
    String? period,
    DateTime? lastUpdated,
  }) {
    return RevenueModel(
      totalRevenue: totalRevenue ?? this.totalRevenue,
      revenueIncrease: revenueIncrease ?? this.revenueIncrease,
      period: period ?? this.period,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

