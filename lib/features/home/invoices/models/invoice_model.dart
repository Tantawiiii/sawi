enum InvoiceStatus {
  paid,
  pending,
  draft,
  cancelled,
}

class InvoiceModel {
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

  InvoiceModel({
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
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_id': companyId,
      'client': client,
      'reference': reference,
      'description': description,
      'issue_date': issueDate.toIso8601String(),
      'due_date': dueDate?.toIso8601String(),
      'payment_term_id': paymentTermId,
      'client_unique_number': clientUniqueNumber,
      'terms_conditions': termsConditions,
      'notes': notes,
      'status': _statusToString(status),
      'type': type,
      'total_amount': totalAmount,
      if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updated_at': updatedAt!.toIso8601String(),
    };
  }

  static InvoiceStatus _parseStatus(String? status) {
    if (status == null) return InvoiceStatus.draft;
    switch (status.toLowerCase()) {
      case 'paid':
        return InvoiceStatus.paid;
      case 'pending':
        return InvoiceStatus.pending;
      case 'partially':
        return InvoiceStatus.pending;
      case 'draft':
        return InvoiceStatus.draft;
      case 'cancelled':
        return InvoiceStatus.cancelled;
      default:
        return InvoiceStatus.draft;
    }
  }

  static String _statusToString(InvoiceStatus status) {
    switch (status) {
      case InvoiceStatus.paid:
        return 'paid';
      case InvoiceStatus.pending:
        return 'pending';
      case InvoiceStatus.draft:
        return 'draft';
      case InvoiceStatus.cancelled:
        return 'cancelled';
    }
  }

  // Getters for backward compatibility
  String get idString => id.toString();
  String get referenceNumber => reference;
  String get clientName => client;
  double get amount => totalAmount;

  InvoiceModel copyWith({
    int? id,
    int? companyId,
    String? client,
    String? reference,
    String? description,
    DateTime? issueDate,
    DateTime? dueDate,
    int? paymentTermId,
    String? clientUniqueNumber,
    String? termsConditions,
    String? notes,
    InvoiceStatus? status,
    String? type,
    double? totalAmount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return InvoiceModel(
      id: id ?? this.id,
      companyId: companyId ?? this.companyId,
      client: client ?? this.client,
      reference: reference ?? this.reference,
      description: description ?? this.description,
      issueDate: issueDate ?? this.issueDate,
      dueDate: dueDate ?? this.dueDate,
      paymentTermId: paymentTermId ?? this.paymentTermId,
      clientUniqueNumber: clientUniqueNumber ?? this.clientUniqueNumber,
      termsConditions: termsConditions ?? this.termsConditions,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      type: type ?? this.type,
      totalAmount: totalAmount ?? this.totalAmount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

