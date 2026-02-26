class CompanyProfileModel {
  final int id;
  final String nameEn;
  final String nameAr;
  final String phoneNumber;
  final String email;
  final String uniqueIdentifier;
  final String taxIdNumber;
  final String commercialRegistrationNumber;
  final int yearsInOperation;
  final String registrationStatus;
  final int createdInvoicesCount;
  final String? logoUrl;
  final CompanyAddress? address;
  final CompanyOperationalData? operationalData;
  final CompanyContactPerson? contactPerson;
  final CompanyBankingDetails? bankingDetails;
  final List<CompanyDocument> documents;
  final String createdAt;
  final String updatedAt;

  CompanyProfileModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.phoneNumber,
    required this.email,
    required this.uniqueIdentifier,
    required this.taxIdNumber,
    required this.commercialRegistrationNumber,
    required this.yearsInOperation,
    required this.registrationStatus,
    required this.createdInvoicesCount,
    this.logoUrl,
    this.address,
    this.operationalData,
    this.contactPerson,
    this.bankingDetails,
    required this.documents,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Convenience getter for single name (prefers English).
  String get name => nameEn.isNotEmpty ? nameEn : nameAr;

  factory CompanyProfileModel.fromJson(Map<String, dynamic> json) {
    return CompanyProfileModel(
      id: json['id'] as int,
      nameEn: json['name_en'] as String? ?? json['name'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
      phoneNumber: json['phone_number'] as String? ?? '',
      email: json['email'] as String? ?? '',
      uniqueIdentifier: json['unique_identifier'] as String? ?? '',
      taxIdNumber: json['tax_id_number'] as String? ?? '',
      commercialRegistrationNumber:
          json['commercial_registration_number'] as String? ?? '',
      yearsInOperation: json['years_in_operation'] as int? ?? 0,
      registrationStatus: json['registration_status'] as String? ?? '',
      createdInvoicesCount: json['created_invoices_count'] as int? ?? 0,
      logoUrl: json['logo_url'] as String?,
      address: json['address'] != null
          ? CompanyAddress.fromJson(json['address'] as Map<String, dynamic>)
          : null,
      operationalData: json['operational_data'] != null
          ? CompanyOperationalData.fromJson(
              json['operational_data'] as Map<String, dynamic>)
          : null,
      contactPerson: json['contact_person'] != null
          ? CompanyContactPerson.fromJson(
              json['contact_person'] as Map<String, dynamic>)
          : null,
      bankingDetails: json['banking_details'] != null
          ? CompanyBankingDetails.fromJson(
              json['banking_details'] as Map<String, dynamic>)
          : null,
      documents: (json['documents'] as List<dynamic>?)
              ?.map((item) =>
                  CompanyDocument.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String? ?? '',
    );
  }
}

class CompanyAddress {
  final String? nationalAddress;
  final String? streetAddress1;
  final String? streetAddress2;
  final CompanyCity? city;

  CompanyAddress({
    this.nationalAddress,
    this.streetAddress1,
    this.streetAddress2,
    this.city,
  });

  factory CompanyAddress.fromJson(Map<String, dynamic> json) {
    return CompanyAddress(
      nationalAddress: json['national_address'] as String?,
      streetAddress1: json['street_address_1'] as String?,
      streetAddress2: json['street_address_2'] as String?,
      city: json['city'] != null
          ? CompanyCity.fromJson(json['city'] as Map<String, dynamic>)
          : null,
    );
  }
}

class CompanyCity {
  final int id;
  final String nameEn;
  final String nameAr;

  CompanyCity({
    required this.id,
    required this.nameEn,
    required this.nameAr,
  });

  /// Convenience getter for single name (prefers English).
  String get name => nameEn.isNotEmpty ? nameEn : nameAr;

  factory CompanyCity.fromJson(Map<String, dynamic> json) {
    return CompanyCity(
      id: json['id'] as int,
      nameEn: json['name_en'] as String? ?? json['name'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
    );
  }
}

class CompanyOperationalData {
  final CompanyType? companyType;
  final BusinessActivity? businessActivity;
  final CompanySize? companySize;
  final RevenueRange? revenueRange;

  CompanyOperationalData({
    this.companyType,
    this.businessActivity,
    this.companySize,
    this.revenueRange,
  });

  factory CompanyOperationalData.fromJson(Map<String, dynamic> json) {
    return CompanyOperationalData(
      companyType: json['company_type'] != null
          ? CompanyType.fromJson(json['company_type'] as Map<String, dynamic>)
          : null,
      businessActivity: json['business_activity'] != null
          ? BusinessActivity.fromJson(
              json['business_activity'] as Map<String, dynamic>)
          : null,
      companySize: json['company_size'] != null
          ? CompanySize.fromJson(json['company_size'] as Map<String, dynamic>)
          : null,
      revenueRange: json['revenue_range'] != null
          ? RevenueRange.fromJson(
              json['revenue_range'] as Map<String, dynamic>)
          : null,
    );
  }
}

class CompanyType {
  final int id;
  final String nameEn;
  final String nameAr;

  CompanyType({
    required this.id,
    required this.nameEn,
    required this.nameAr,
  });

  String get name => nameEn.isNotEmpty ? nameEn : nameAr;

  factory CompanyType.fromJson(Map<String, dynamic> json) {
    return CompanyType(
      id: json['id'] as int,
      nameEn: json['name_en'] as String? ?? json['name'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
    );
  }
}

class BusinessActivity {
  final int id;
  final String nameEn;
  final String nameAr;

  BusinessActivity({
    required this.id,
    required this.nameEn,
    required this.nameAr,
  });

  String get name => nameEn.isNotEmpty ? nameEn : nameAr;

  factory BusinessActivity.fromJson(Map<String, dynamic> json) {
    return BusinessActivity(
      id: json['id'] as int,
      nameEn: json['name_en'] as String? ?? json['name'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
    );
  }
}

class CompanySize {
  final int id;
  final String value;

  CompanySize({
    required this.id,
    required this.value,
  });

  factory CompanySize.fromJson(Map<String, dynamic> json) {
    return CompanySize(
      id: json['id'] as int,
      value: json['value'] as String? ?? '',
    );
  }
}

class RevenueRange {
  final int id;
  final String value;

  RevenueRange({
    required this.id,
    required this.value,
  });

  factory RevenueRange.fromJson(Map<String, dynamic> json) {
    return RevenueRange(
      id: json['id'] as int,
      value: json['value'] as String? ?? '',
    );
  }
}

class CompanyContactPerson {
  final String? clientNameEn;
  final String? clientNameAr;
  final String? nationalIdNumber;

  CompanyContactPerson({
    this.clientNameEn,
    this.clientNameAr,
    this.nationalIdNumber,
  });

  factory CompanyContactPerson.fromJson(Map<String, dynamic> json) {
    return CompanyContactPerson(
      clientNameEn: json['client_name_en'] as String?,
      clientNameAr: json['client_name_ar'] as String?,
      nationalIdNumber: json['national_id_number'] as String?,
    );
  }
}

class CompanyBankingDetails {
  final String? ibanNumber;
  final int? bankId;
  final String? bankNameEn;
  final String? bankNameAr;

  CompanyBankingDetails({
    this.ibanNumber,
    this.bankId,
    this.bankNameEn,
    this.bankNameAr,
  });

  String? get bankName => bankNameEn ?? bankNameAr;

  factory CompanyBankingDetails.fromJson(Map<String, dynamic> json) {
    return CompanyBankingDetails(
      ibanNumber: json['iban_number'] as String?,
      bankId: json['bank_id'] as int?,
      bankNameEn: json['bank_name_en'] as String? ?? json['bank_name'] as String?,
      bankNameAr: json['bank_name_ar'] as String?,
    );
  }
}

class CompanyDocument {
  final int id;
  final String documentType;
  final String? fileUrl;
  final String uploadedAt;

  CompanyDocument({
    required this.id,
    required this.documentType,
    this.fileUrl,
    required this.uploadedAt,
  });

  factory CompanyDocument.fromJson(Map<String, dynamic> json) {
    return CompanyDocument(
      id: json['id'] as int,
      documentType: json['document_type'] as String? ?? '',
      fileUrl: json['file_url'] as String?,
      uploadedAt: json['uploaded_at'] as String? ?? '',
    );
  }
}

class CompanyProfileResponseModel {
  final bool success;
  final String message;
  final CompanyProfileModel data;

  CompanyProfileResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory CompanyProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return CompanyProfileResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: CompanyProfileModel.fromJson(
          json['data'] as Map<String, dynamic>),
    );
  }
}

