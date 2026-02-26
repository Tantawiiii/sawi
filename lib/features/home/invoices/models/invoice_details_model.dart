import 'invoice_history_model.dart';
import 'invoice_model.dart';
import 'invoice_product_item_model.dart';

class InvoiceDetailsModel {
  final int id;
  final int companyId;
  final String client;
  final String reference;
  final String? description;
  final DateTime issueDate;
  final DateTime? dueDate;
  final int? paymentTermId;
  final String? clientUniqueNumber;
  final String? termsConditions;
  final String? notes;
  final InvoiceStatus status;
  final String type;
  final double totalAmount;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<InvoiceProductItemModel> productItems;
  final List<InvoiceHistoryModel> histories;

  InvoiceDetailsModel({
    required this.id,
    required this.companyId,
    required this.client,
    required this.reference,
    this.description,
    required this.issueDate,
    this.dueDate,
    this.paymentTermId,
    this.clientUniqueNumber,
    this.termsConditions,
    this.notes,
    required this.status,
    required this.type,
    required this.totalAmount,
    this.createdAt,
    this.updatedAt,
    required this.productItems,
    required this.histories,
  });

  factory InvoiceDetailsModel.fromJson(Map<String, dynamic> json) {
    return InvoiceDetailsModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      companyId: (json['company_id'] as num?)?.toInt() ?? 0,
      client: json['client'] as String? ?? '',
      reference: json['reference'] as String? ?? '',
      description: json['description'] as String?,
      issueDate: json['issue_date'] != null
          ? DateTime.parse(json['issue_date'] as String)
          : DateTime.now(),
      dueDate: json['due_date'] != null
          ? DateTime.parse(json['due_date'] as String)
          : null,
      paymentTermId: (json['payment_term_id'] as num?)?.toInt(),
      clientUniqueNumber: json['client_unique_number'] as String?,
      termsConditions: json['terms_conditions'] as String?,
      notes: json['notes'] as String?,
      status: _parseStatus(json['status'] as String?),
      type: json['type'] as String? ?? 'new',
      totalAmount: _parseAmount(json['total_amount']),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      productItems: (json['invoice_product_items'] as List<dynamic>?)
              ?.map((item) => InvoiceProductItemModel.fromJson(
                    item as Map<String, dynamic>,
                  ))
              .toList() ??
          [],
      histories: (json['histories'] as List<dynamic>?)
              ?.map((item) => InvoiceHistoryModel.fromJson(
                    item as Map<String, dynamic>,
                  ))
              .toList() ??
          [],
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

  static InvoiceStatus _parseStatus(String? status) {
    if (status == null) return InvoiceStatus.draft;
    switch (status.toLowerCase()) {
      case 'paid':
        return InvoiceStatus.paid;
      case 'pending':
        return InvoiceStatus.pending;
      case 'draft':
        return InvoiceStatus.draft;
      case 'cancelled':
        return InvoiceStatus.cancelled;
      default:
        return InvoiceStatus.draft;
    }
  }
}

