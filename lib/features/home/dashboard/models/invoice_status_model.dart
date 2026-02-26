enum InvoiceStatusType {
  paid,
  processed,
  pending,
}

class InvoiceStatusModel {
  final int paidCount;
  final int processedCount;
  final int pendingCount;

  InvoiceStatusModel({
    required this.paidCount,
    required this.processedCount,
    required this.pendingCount,
  });

  // Factory constructor for JSON deserialization
  factory InvoiceStatusModel.fromJson(Map<String, dynamic> json) {
    return InvoiceStatusModel(
      paidCount: json['paid_count'] as int? ??
          json['paidCount'] as int? ??
          json['paid'] as int? ??
          0,
      processedCount: json['processed_count'] as int? ??
          json['processedCount'] as int? ??
          json['processed'] as int? ??
          0,
      pendingCount: json['pending_count'] as int? ??
          json['pendingCount'] as int? ??
          json['pending'] as int? ??
          0,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'paid_count': paidCount,
      'processed_count': processedCount,
      'pending_count': pendingCount,
    };
  }

  // Get total invoices
  int get totalInvoices => paidCount + processedCount + pendingCount;

  // Get percentage for each status
  double get paidPercentage =>
      totalInvoices > 0 ? (paidCount / totalInvoices) : 0.0;

  double get processedPercentage =>
      totalInvoices > 0 ? (processedCount / totalInvoices) : 0.0;

  double get pendingPercentage =>
      totalInvoices > 0 ? (pendingCount / totalInvoices) : 0.0;

  // Copy with method for immutability
  InvoiceStatusModel copyWith({
    int? paidCount,
    int? processedCount,
    int? pendingCount,
  }) {
    return InvoiceStatusModel(
      paidCount: paidCount ?? this.paidCount,
      processedCount: processedCount ?? this.processedCount,
      pendingCount: pendingCount ?? this.pendingCount,
    );
  }
}

