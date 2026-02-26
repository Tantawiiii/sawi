import 'dart:io';

/// Model representing client form data for create/update operations
class ClientFormData {
  final String clientName;
  final String companyLegalNameAr;
  final String companyLegalNameEn;
  final String taxNumber;
  final String streetAddress1;
  final String? streetAddress2;
  final int? cityId;
  final String? website;
  final String? companyNationalAddress;
  final bool? isCompany;
  final String? clientStatus;

  // Contact Information
  final String primaryContactNumber;
  final String primaryContactEmail;
  final String? secondaryContactNumber;
  final String? secondaryContactEmail;

  // Banking Information
  final int? bankNameId;
  final String? bankIbanNumber;

  // Documents
  final List<ClientDocumentFile> documents;

  const ClientFormData({
    required this.clientName,
    required this.companyLegalNameAr,
    required this.companyLegalNameEn,
    required this.taxNumber,
    required this.streetAddress1,
    this.streetAddress2,
    this.cityId,
    this.website,
    this.companyNationalAddress,
    this.isCompany,
    this.clientStatus,
    required this.primaryContactNumber,
    required this.primaryContactEmail,
    this.secondaryContactNumber,
    this.secondaryContactEmail,
    this.bankNameId,
    this.bankIbanNumber,
    this.documents = const [],
  });
}

/// Model representing a document file for client form
class ClientDocumentFile {
  final File? file;
  final String documentType;
  final String filePath;

  const ClientDocumentFile({
    this.file,
    required this.documentType,
    required this.filePath,
  });
}

