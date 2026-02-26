
class PaymentInvoiceModel {
  final int id;
  final int companyId;
  final String reference;
  final String? description;
  final int? clientId;
  final DateTime issueDate;
  final DateTime? dueDate;
  final int? paymentTermId;
  final String? clientUniqueIdentifier;
  final String? termsConditions;
  final String? notes;
  final String status;
  final String type;
  final double totalAmount;
  final int? createdBy;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  PaymentInvoiceModel({
    required this.id,
    required this.companyId,
    required this.reference,
    this.description,
    this.clientId,
    required this.issueDate,
    this.dueDate,
    this.paymentTermId,
    this.clientUniqueIdentifier,
    this.termsConditions,
    this.notes,
    required this.status,
    required this.type,
    required this.totalAmount,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory PaymentInvoiceModel.fromJson(Map<String, dynamic> json) {
    return PaymentInvoiceModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      companyId: (json['company_id'] as num?)?.toInt() ?? 0,
      reference: json['reference'] as String? ?? '',
      description: json['description'] as String?,
      clientId: (json['client_id'] as num?)?.toInt(),
      issueDate: json['issue_date'] != null
          ? DateTime.parse(json['issue_date'] as String)
          : DateTime.now(),
      dueDate: json['due_date'] != null
          ? DateTime.parse(json['due_date'] as String)
          : null,
      paymentTermId: (json['payment_term_id'] as num?)?.toInt(),
      clientUniqueIdentifier: json['client_unique_identifier'] as String?,
      termsConditions: json['terms_conditions'] as String?,
      notes: json['notes'] as String?,
      status: json['status'] as String? ?? '',
      type: json['type'] as String? ?? 'new',
      totalAmount: _parseAmount(json['total_amount']),
      createdBy: (json['created_by'] as num?)?.toInt(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      deletedAt: json['deleted_at'] != null
          ? DateTime.parse(json['deleted_at'] as String)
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
      'reference': reference,
      'description': description,
      'client_id': clientId,
      'issue_date': issueDate.toIso8601String(),
      'due_date': dueDate?.toIso8601String(),
      'payment_term_id': paymentTermId,
      'client_unique_identifier': clientUniqueIdentifier,
      'terms_conditions': termsConditions,
      'notes': notes,
      'status': status,
      'type': type,
      'total_amount': totalAmount,
      'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updated_at': updatedAt!.toIso8601String(),
      if (deletedAt != null) 'deleted_at': deletedAt!.toIso8601String(),
    };
  }
}

class PaymentModel {
  final int id;
  final int companyId;
  final String invoiceReference;
  final DateTime invoiceDueDate;
  final String clientName;
  final PaymentInvoiceModel? invoice;
  final ClientModel? client;
  final double amountDue;
  final double amountRemaining;
  final double totalPaid;
  final String status;
  final int createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<PaymentTransactionModel> transactions;

  PaymentModel({
    required this.id,
    required this.companyId,
    required this.invoiceReference,
    required this.invoiceDueDate,
    required this.clientName,
    this.invoice,
    this.client,
    required this.amountDue,
    required this.amountRemaining,
    required this.totalPaid,
    required this.status,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.transactions,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      companyId: (json['company_id'] as num?)?.toInt() ?? 0,
      invoiceReference: json['invoice_reference'] as String? ?? '',
      invoiceDueDate: json['invoice_due_date'] != null
          ? DateTime.parse(json['invoice_due_date'] as String)
          : DateTime.now(),
      clientName: json['client_name'] as String? ?? '',
      invoice: json['invoice'] != null
          ? PaymentInvoiceModel.fromJson(json['invoice'] as Map<String, dynamic>)
          : null,
      client: json['client'] != null
          ? ClientModel.fromJson(json['client'] as Map<String, dynamic>)
          : null,
      amountDue: (json['amount_due'] as num?)?.toDouble() ?? 0.0,
      amountRemaining: (json['amount_remaining'] as num?)?.toDouble() ?? 0.0,
      totalPaid: (json['total_paid'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? '',
      createdBy: (json['created_by'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
      transactions: (json['transactions'] as List<dynamic>?)
              ?.map((item) => PaymentTransactionModel.fromJson(
                    item as Map<String, dynamic>,
                  ))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_id': companyId,
      'invoice_reference': invoiceReference,
      'invoice_due_date': invoiceDueDate.toIso8601String(),
      'client_name': clientName,
      'invoice': invoice?.toJson(),
      'client': client?.toJson(),
      'amount_due': amountDue,
      'amount_remaining': amountRemaining,
      'total_paid': totalPaid,
      'status': status,
      'created_by': createdBy,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'transactions': transactions.map((t) => t.toJson()).toList(),
    };
  }
}

class PaymentTransactionModel {
  final int id;
  final int paymentId;
  final String paymentMethod;
  final double amountPaid;
  final String? referenceImage;
  final String? notes;
  final DateTime? paymentDate;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  PaymentTransactionModel({
    required this.id,
    required this.paymentId,
    required this.paymentMethod,
    required this.amountPaid,
    this.referenceImage,
    this.notes,
    this.paymentDate,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PaymentTransactionModel.fromJson(Map<String, dynamic> json) {
    return PaymentTransactionModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      paymentId: (json['payment_id'] as num?)?.toInt() ?? 0,
      paymentMethod: json['payment_method'] as String? ?? '',
      amountPaid: (json['amount_paid'] as num?)?.toDouble() ?? 0.0,
      referenceImage: json['reference_image'] as String?,
      notes: json['notes'] as String?,
      paymentDate: json['payment_date'] != null
          ? DateTime.tryParse(json['payment_date'] as String)
          : null,
      isActive: (json['is_active'] as bool?) ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'payment_id': paymentId,
      'payment_method': paymentMethod,
      'amount_paid': amountPaid,
      'reference_image': referenceImage,
      'notes': notes,
      'payment_date': paymentDate?.toIso8601String(),
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}

class ClientModel {
  final int id;
  final int companyId;
  final String clientUniqueNumber;
  final String clientName;
  final String? companyLegalNameAr;
  final String? companyLegalNameEn;
  final String? website;
  final String? taxNumber;
  final String? streetAddress1;
  final String? streetAddress2;
  final String? companyNationalAddress;
  final int? cityId;
  final int isCompany;
  final String clientStatus;
  final DateTime createdAt;
  final DateTime updatedAt;

  ClientModel({
    required this.id,
    required this.companyId,
    required this.clientUniqueNumber,
    required this.clientName,
    this.companyLegalNameAr,
    this.companyLegalNameEn,
    this.website,
    this.taxNumber,
    this.streetAddress1,
    this.streetAddress2,
    this.companyNationalAddress,
    this.cityId,
    required this.isCompany,
    required this.clientStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      companyId: (json['company_id'] as num?)?.toInt() ?? 0,
      clientUniqueNumber: json['client_unique_number'] as String? ?? '',
      clientName: json['client_name'] as String? ?? '',
      companyLegalNameAr: json['company_legal_name_ar'] as String?,
      companyLegalNameEn: json['company_legal_name_en'] as String?,
      website: json['website'] as String?,
      taxNumber: json['tax_number'] as String?,
      streetAddress1: json['street_address_1'] as String?,
      streetAddress2: json['street_address_2'] as String?,
      companyNationalAddress: json['company_national_address'] as String?,
      cityId: (json['city_id'] as num?)?.toInt(),
      isCompany: (json['is_company'] as num?)?.toInt() ?? 0,
      clientStatus: json['client_status'] as String? ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_id': companyId,
      'client_unique_number': clientUniqueNumber,
      'client_name': clientName,
      'company_legal_name_ar': companyLegalNameAr,
      'company_legal_name_en': companyLegalNameEn,
      'website': website,
      'tax_number': taxNumber,
      'street_address_1': streetAddress1,
      'street_address_2': streetAddress2,
      'company_national_address': companyNationalAddress,
      'city_id': cityId,
      'is_company': isCompany,
      'client_status': clientStatus,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}

