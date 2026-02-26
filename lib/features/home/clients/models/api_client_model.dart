class ApiClientModel {
  final int id;
  final String clientUniqueNumber;
  final String clientName;
  final String? companyLegalName;
  final String? website;
  final String? taxNumber;
  final String? streetAddress1;
  final String? streetAddress2;
  final String? companyNationalAddress;
  final int? cityId;
  final int isCompany;
  final String clientStatus;
  final ApiClientContact? contact;
  final ApiClientBanking? banking;
  final ApiClientFinancial? financial;
  final String createdAt;

  ApiClientModel({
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
    required this.createdAt,
  });

  factory ApiClientModel.fromJson(Map<String, dynamic> json) {
    return ApiClientModel(
      id: json['id'] as int,
      clientUniqueNumber: json['client_unique_number'] as String? ?? '',
      clientName: json['client_name'] as String? ?? '',
      companyLegalName: json['company_legal_name'] as String?,
      website: json['website'] as String?,
      taxNumber: json['tax_number'] as String?,
      streetAddress1: json['street_address_1'] as String?,
      streetAddress2: json['street_address_2'] as String?,
      companyNationalAddress: json['company_national_address'] as String?,
      cityId: json['city_id'] as int?,
      isCompany: json['is_company'] as int? ?? 0,
      clientStatus: json['client_status'] as String? ?? '',
      contact: json['contact'] != null
          ? ApiClientContact.fromJson(json['contact'] as Map<String, dynamic>)
          : null,
      banking: json['banking'] != null
          ? ApiClientBanking.fromJson(json['banking'] as Map<String, dynamic>)
          : null,
      financial: json['financial'] != null
          ? ApiClientFinancial.fromJson(json['financial'] as Map<String, dynamic>)
          : null,
      createdAt: json['created_at'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'client_unique_number': clientUniqueNumber,
      'client_name': clientName,
      if (companyLegalName != null) 'company_legal_name': companyLegalName,
      if (website != null) 'website': website,
      if (taxNumber != null) 'tax_number': taxNumber,
      if (streetAddress1 != null) 'street_address_1': streetAddress1,
      if (streetAddress2 != null) 'street_address_2': streetAddress2,
      if (companyNationalAddress != null)
        'company_national_address': companyNationalAddress,
      if (cityId != null) 'city_id': cityId,
      'is_company': isCompany,
      'client_status': clientStatus,
      if (contact != null) 'contact': contact!.toJson(),
      if (banking != null) 'banking': banking!.toJson(),
      if (financial != null) 'financial': financial!.toJson(),
      'created_at': createdAt,
    };
  }
}

class ApiClientContact {
  final String? primaryContactNumber;
  final String? secondaryContactNumber;
  final String? primaryContactEmail;
  final String? secondaryContactEmail;

  ApiClientContact({
    this.primaryContactNumber,
    this.secondaryContactNumber,
    this.primaryContactEmail,
    this.secondaryContactEmail,
  });

  factory ApiClientContact.fromJson(Map<String, dynamic> json) {
    return ApiClientContact(
      primaryContactNumber: json['primary_contact_number'] as String?,
      secondaryContactNumber: json['secondary_contact_number'] as String?,
      primaryContactEmail: json['primary_contact_email'] as String?,
      secondaryContactEmail: json['secondary_contact_email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (primaryContactNumber != null)
        'primary_contact_number': primaryContactNumber,
      if (secondaryContactNumber != null)
        'secondary_contact_number': secondaryContactNumber,
      if (primaryContactEmail != null)
        'primary_contact_email': primaryContactEmail,
      if (secondaryContactEmail != null)
        'secondary_contact_email': secondaryContactEmail,
    };
  }
}

class ApiClientBanking {
  final int? bankNameId;
  final String? bankIbanNumber;

  ApiClientBanking({
    this.bankNameId,
    this.bankIbanNumber,
  });

  factory ApiClientBanking.fromJson(Map<String, dynamic> json) {
    return ApiClientBanking(
      bankNameId: json['bank_name_id'] as int?,
      bankIbanNumber: json['bank_iban_number'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (bankNameId != null) 'bank_name_id': bankNameId,
      if (bankIbanNumber != null) 'bank_iban_number': bankIbanNumber,
    };
  }
}

class ApiClientFinancial {
  final String totalBalance;
  final String latePayments;
  final int totalInvoices;

  ApiClientFinancial({
    required this.totalBalance,
    required this.latePayments,
    required this.totalInvoices,
  });

  factory ApiClientFinancial.fromJson(Map<String, dynamic> json) {
    return ApiClientFinancial(
      totalBalance: json['total_balance'] as String? ?? '0',
      latePayments: json['late_payments'] as String? ?? '0',
      totalInvoices: json['total_invoices'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_balance': totalBalance,
      'late_payments': latePayments,
      'total_invoices': totalInvoices,
    };
  }
}

