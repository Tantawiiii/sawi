import 'invoice_status_model.dart';

class InvoiceStatusCountsResponseModel {
  final bool success;
  final String message;
  final InvoiceStatusCountsData data;

  InvoiceStatusCountsResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory InvoiceStatusCountsResponseModel.fromJson(Map<String, dynamic> json) {
    return InvoiceStatusCountsResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: InvoiceStatusCountsData.fromJson(
        json['data'] as Map<String, dynamic>,
      ),
    );
  }
}

class InvoiceStatusCountsData {
  final int cancelled;
  final int paid;
  final int pending;
  final int draft;
  final int partially;

  InvoiceStatusCountsData({
    required this.cancelled,
    required this.paid,
    required this.pending,
    required this.draft,
    required this.partially,
  });

  factory InvoiceStatusCountsData.fromJson(Map<String, dynamic> json) {
    return InvoiceStatusCountsData(
      cancelled: json['cancelled'] as int? ?? 0,
      paid: json['paid'] as int? ?? 0,
      pending: json['pending'] as int? ?? 0,
      draft: json['draft'] as int? ?? 0,
      partially: json['partially'] as int? ?? 0,
    );
  }

  // Convert to InvoiceStatusModel format (mapping partially to processed)
  InvoiceStatusModel toInvoiceStatusModel() {
    return InvoiceStatusModel(
      paidCount: paid,
      processedCount: partially, // Map partially to processed
      pendingCount: pending,
    );
  }
}

