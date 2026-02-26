import '../../../../core/network/api_constants.dart';

class CompanyUserModel {
  final int id;
  final int companyId;
  final String firstName;
  final String lastName;
  final String email;
  final String role;
  final bool isActive;
  final bool twoFactorAuthentication;
  final String? lastLoginAt;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  final String? image;
  final CompanyModel? company;

  CompanyUserModel({
    required this.id,
    required this.companyId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    required this.isActive,
    required this.twoFactorAuthentication,
    this.lastLoginAt,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    this.image,
    this.company,
  });

  factory CompanyUserModel.fromJson(Map<String, dynamic> json) {
    return CompanyUserModel(
      id: json['id'] as int,
      companyId: json['company_id'] as int,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      isActive: json['is_active'] as bool,
      twoFactorAuthentication: json['two_factor_authentication'] as bool,
      lastLoginAt: json['last_login_at'] as String?,
      deletedAt: json['deleted_at'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      image: json['image'] as String?,
      company: json['company'] != null
          ? CompanyModel.fromJson(json['company'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_id': companyId,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'role': role,
      'is_active': isActive,
      'two_factor_authentication': twoFactorAuthentication,
      'last_login_at': lastLoginAt,
      'deleted_at': deletedAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'image': image,
      'company': company?.toJson(),
    };
  }

  String? getImageUrl() {
    if (image == null || image!.isEmpty) return null;
    final imagePath = image!.startsWith('/') ? image!.substring(1) : image!;

    return '${ApiConstants.baseUrl}/storage/$imagePath';
  }
}

class CompanyModel {
  final int id;
  final int companyTypeId;
  final int businessActivityId;
  final int companySizeId;
  final int revenueRangeId;
  final int cityId;
  final String nameAr;
  final String nameEn;
  final String phoneNumber;
  final String uniqueIdentifier;
  final String email;
  final String logo;
  final int yearsInOperation;
  final String companyNationalAddress;
  final String taxIdNumber;
  final String commercialRegistrationNumber;
  final String streetAddress1;
  final String? streetAddress2;
  final int createdInvoicesCount;
  final String registrationStatus;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;

  CompanyModel({
    required this.id,
    required this.companyTypeId,
    required this.businessActivityId,
    required this.companySizeId,
    required this.revenueRangeId,
    required this.cityId,
    required this.nameAr,
    required this.nameEn,
    required this.phoneNumber,
    required this.uniqueIdentifier,
    required this.email,
    required this.logo,
    required this.yearsInOperation,
    required this.companyNationalAddress,
    required this.taxIdNumber,
    required this.commercialRegistrationNumber,
    required this.streetAddress1,
    this.streetAddress2,
    required this.createdInvoicesCount,
    required this.registrationStatus,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      id: json['id'] as int,
      companyTypeId: json['company_type_id'] as int,
      businessActivityId: json['business_activity_id'] as int,
      companySizeId: json['company_size_id'] as int,
      revenueRangeId: json['revenue_range_id'] as int,
      cityId: json['city_id'] as int,
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String,
      phoneNumber: json['phone_number'] as String,
      uniqueIdentifier: json['unique_identifier'] as String,
      email: json['email'] as String,
      logo: json['logo'] as String,
      yearsInOperation: json['years_in_operation'] as int,
      companyNationalAddress: json['company_national_address'] as String,
      taxIdNumber: json['tax_id_number'] as String,
      commercialRegistrationNumber:
          json['commercial_registration_number'] as String,
      streetAddress1: json['street_address_1'] as String,
      streetAddress2: json['street_address_2'] as String?,
      createdInvoicesCount: json['created_invoices_count'] as int,
      registrationStatus: json['registration_status'] as String,
      deletedAt: json['deleted_at'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_type_id': companyTypeId,
      'business_activity_id': businessActivityId,
      'company_size_id': companySizeId,
      'revenue_range_id': revenueRangeId,
      'city_id': cityId,
      'name_ar': nameAr,
      'name_en': nameEn,
      'phone_number': phoneNumber,
      'unique_identifier': uniqueIdentifier,
      'email': email,
      'logo': logo,
      'years_in_operation': yearsInOperation,
      'company_national_address': companyNationalAddress,
      'tax_id_number': taxIdNumber,
      'commercial_registration_number': commercialRegistrationNumber,
      'street_address_1': streetAddress1,
      'street_address_2': streetAddress2,
      'created_invoices_count': createdInvoicesCount,
      'registration_status': registrationStatus,
      'deleted_at': deletedAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
