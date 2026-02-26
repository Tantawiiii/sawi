class ClientDetailsModel {
  final int id;
  final String clientUniqueNumber;
  final String clientName;
  final ClientLegalName? companyLegalName;
  final String? website;
  final String? taxNumber;
  final String? streetAddress1;
  final String? streetAddress2;
  final String? companyNationalAddress;
  final int? cityId;
  final int isCompany;
  final String clientStatus;
  final ClientContact? contact;
  final ClientBanking? banking;
  final ClientFinancial? financial;
  final List<ClientDocument> documents;
  final List<ClientHistory> histories;
  final String createdAt;

  ClientDetailsModel({
    required this.id,
    required this.clientUniqueNumber,
    required this.clientName,
    this.companyLegalName,
    this.website,
    this.taxNumber,
    this.streetAddress1,
    this.streetAddress2,
    this.companyNationalAddress,
    this.cityId,
    required this.isCompany,
    required this.clientStatus,
    this.contact,
    this.banking,
    this.financial,
    required this.documents,
    required this.histories,
    required this.createdAt,
  });

  factory ClientDetailsModel.fromJson(Map<String, dynamic> json) {
    return ClientDetailsModel(
      id: (json['id'] as num).toInt(),
      clientUniqueNumber: _stringFromDynamic(json['client_unique_number']) ?? '',
      clientName: _stringFromDynamic(json['client_name']) ?? '',
      companyLegalName: _parseCompanyLegalName(json['company_legal_name']),
      website: _stringFromDynamic(json['website']),
      taxNumber: _stringFromDynamic(json['tax_number']),
      streetAddress1: _stringFromDynamic(json['street_address_1']),
      streetAddress2: _stringFromDynamic(json['street_address_2']),
      companyNationalAddress: _stringFromDynamic(json['company_national_address']),
      cityId: (json['city_id'] as num?)?.toInt(),
      isCompany: (json['is_company'] as num?)?.toInt() ?? 0,
      clientStatus: _stringFromDynamic(json['client_status']) ?? '',
      contact: json['contact'] != null && json['contact'] is Map<String, dynamic>
          ? ClientContact.fromJson(json['contact'] as Map<String, dynamic>)
          : null,
      banking: json['banking'] != null && json['banking'] is Map<String, dynamic>
          ? ClientBanking.fromJson(json['banking'] as Map<String, dynamic>)
          : null,
      financial: json['financial'] != null && json['financial'] is Map<String, dynamic>
          ? ClientFinancial.fromJson(json['financial'] as Map<String, dynamic>)
          : null,
      documents:
          (json['documents'] as List<dynamic>?)
              ?.map(
                (item) => ClientDocument.fromJson(item as Map<String, dynamic>),
              )
              .toList() ??
          [],
      histories:
          (json['histories'] as List<dynamic>?)
              ?.map(
                (item) => ClientHistory.fromJson(item as Map<String, dynamic>),
              )
              .toList() ??
          [],
      createdAt: _stringFromDynamic(json['created_at']) ?? '',
    );
  }

  static String? _stringFromDynamic(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is num) return value.toString();
    return null;
  }

  static ClientLegalName? _parseCompanyLegalName(dynamic value) {
    if (value == null) return null;
    if (value is String) {
      return ClientLegalName(companyLegalNameEn: value, companyLegalNameAr: null);
    }
    if (value is Map<String, dynamic>) {
      return ClientLegalName.fromJson(value);
    }
    return null;
  }
}

class ClientLegalName {
  final String? companyLegalNameAr;
  final String? companyLegalNameEn;

  ClientLegalName({this.companyLegalNameAr, this.companyLegalNameEn});

  factory ClientLegalName.fromJson(Map<String, dynamic> json) {
    return ClientLegalName(
      companyLegalNameAr: json['company_legal_name_ar'] as String?,
      companyLegalNameEn: json['company_legal_name_en'] as String?,
    );
  }
}

class ClientContact {
  final String? primaryContactNumber;
  final String? secondaryContactNumber;
  final String? primaryContactEmail;
  final String? secondaryContactEmail;

  ClientContact({
    this.primaryContactNumber,
    this.secondaryContactNumber,
    this.primaryContactEmail,
    this.secondaryContactEmail,
  });

  factory ClientContact.fromJson(Map<String, dynamic> json) {
    return ClientContact(
      primaryContactNumber: _stringFromDynamic(json['primary_contact_number']),
      secondaryContactNumber: _stringFromDynamic(json['secondary_contact_number']),
      primaryContactEmail: _stringFromDynamic(json['primary_contact_email']),
      secondaryContactEmail: _stringFromDynamic(json['secondary_contact_email']),
    );
  }

  static String? _stringFromDynamic(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is num) return value.toString();
    return null;
  }
}

class ClientBanking {
  final int? bankNameId;
  final String? bankIbanNumber;

  ClientBanking({this.bankNameId, this.bankIbanNumber});

  factory ClientBanking.fromJson(Map<String, dynamic> json) {
    return ClientBanking(
      bankNameId: (json['bank_name_id'] as num?)?.toInt(),
      bankIbanNumber: _stringFromDynamic(json['bank_iban_number']),
    );
  }

  static String? _stringFromDynamic(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is num) return value.toString();
    return null;
  }
}

class ClientFinancial {
  final String totalBalance;
  final String latePayments;
  final int totalInvoices;

  ClientFinancial({
    required this.totalBalance,
    required this.latePayments,
    required this.totalInvoices,
  });

  factory ClientFinancial.fromJson(Map<String, dynamic> json) {
    return ClientFinancial(
      totalBalance: _stringFromDynamic(json['total_balance']) ?? '0',
      latePayments: _stringFromDynamic(json['late_payments']) ?? '0',
      totalInvoices: (json['total_invoices'] as num?)?.toInt() ?? 0,
    );
  }

  static String? _stringFromDynamic(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is num) return value.toString();
    return null;
  }
}

class ClientDocument {
  final int id;
  final String documentType;
  final String? filePath;
  final String uploadDate;

  ClientDocument({
    required this.id,
    required this.documentType,
    this.filePath,
    required this.uploadDate,
  });

  factory ClientDocument.fromJson(Map<String, dynamic> json) {
    return ClientDocument(
      id: (json['id'] as num).toInt(),
      documentType: json['document_type'] as String? ?? '',
      filePath: json['file_path'] as String?,
      uploadDate: _stringFromDynamic(json['upload_date']) ?? '',
    );
  }

  static String? _stringFromDynamic(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is num) return value.toString();
    return null;
  }
}

class ClientHistory {
  final int clientId;
  final String actionType;
  final int actionBy;
  final String createdDate;

  ClientHistory({
    required this.clientId,
    required this.actionType,
    required this.actionBy,
    required this.createdDate,
  });

  factory ClientHistory.fromJson(Map<String, dynamic> json) {
    int actionByValue = 0;
    final actionByData = json['action_by'];
    if (actionByData != null) {
      if (actionByData is Map<String, dynamic>) {
        // Extract id from the action_by map
        actionByValue = (actionByData['id'] as num?)?.toInt() ?? 0;
      } else if (actionByData is num) {
        actionByValue = actionByData.toInt();
      } else if (actionByData is int) {
        actionByValue = actionByData;
      }
    }

    return ClientHistory(
      clientId: (json['client_id'] as num).toInt(),
      actionType: json['action_type'] as String? ?? '',
      actionBy: actionByValue,
      createdDate: _stringFromDynamic(json['created_date']) ?? '',
    );
  }

  static String? _stringFromDynamic(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is num) return value.toString();
    return null;
  }
}
