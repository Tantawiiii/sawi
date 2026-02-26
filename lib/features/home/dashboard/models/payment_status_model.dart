class PaymentStatusModel {
  final double receivables;
  final double payables;

  PaymentStatusModel({
    required this.receivables,
    required this.payables,
  });

  // Factory constructor for JSON deserialization
  factory PaymentStatusModel.fromJson(Map<String, dynamic> json) {
    return PaymentStatusModel(
      receivables: (json['receivables'] as num?)?.toDouble() ?? 0.0,
      payables: (json['payables'] as num?)?.toDouble() ?? 0.0,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'receivables': receivables,
      'payables': payables,
    };
  }

  // Get net amount (receivables - payables)
  double get netAmount => receivables - payables;

  // Copy with method for immutability
  PaymentStatusModel copyWith({
    double? receivables,
    double? payables,
  }) {
    return PaymentStatusModel(
      receivables: receivables ?? this.receivables,
      payables: payables ?? this.payables,
    );
  }
}

