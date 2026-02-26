import 'package:dio/dio.dart';

import '../models/client_form_data.dart';

/// Service responsible for converting ClientFormData to FormData
/// for multipart/form-data requests
class ClientFormDataService {
  /// Converts [ClientFormData] to [FormData] for API submission
  /// 
  /// Handles:
  /// - Text fields mapping
  /// - Nested contact and banking data
  /// - File uploads for documents
  /// 
  /// Throws [Exception] if file operations fail
  Future<FormData> toFormData(ClientFormData formData) async {
    final dioFormData = FormData();

    // Add basic client information fields
    dioFormData.fields.addAll(_buildBasicFields(formData));

    // Add contact information fields
    dioFormData.fields.addAll(_buildContactFields(formData));

    // Add banking information fields
    dioFormData.fields.addAll(_buildBankingFields(formData));

    // Add document files
    await _addDocumentFiles(dioFormData, formData.documents);

    return dioFormData;
  }

  /// Builds basic client information fields
  List<MapEntry<String, String>> _buildBasicFields(ClientFormData formData) {
    final fields = <MapEntry<String, String>>[
      MapEntry('client_name', formData.clientName),
      MapEntry('company_legal_name_ar', formData.companyLegalNameAr),
      MapEntry('company_legal_name_en', formData.companyLegalNameEn),
      MapEntry('tax_number', formData.taxNumber),
      MapEntry('street_address_1', formData.streetAddress1),
    ];

    // Add optional fields
    if (formData.streetAddress2 != null && formData.streetAddress2!.isNotEmpty) {
      fields.add(MapEntry('street_address_2', formData.streetAddress2!));
    }

    if (formData.cityId != null) {
      fields.add(MapEntry('city_id', formData.cityId.toString()));
    }

    if (formData.website != null && formData.website!.isNotEmpty) {
      fields.add(MapEntry('website', formData.website!));
    }

    if (formData.companyNationalAddress != null &&
        formData.companyNationalAddress!.isNotEmpty) {
      fields.add(
        MapEntry('company_national_address', formData.companyNationalAddress!),
      );
    }

    if (formData.isCompany != null) {
      fields.add(MapEntry('is_company', formData.isCompany.toString()));
    }

    if (formData.clientStatus != null) {
      fields.add(MapEntry('client_status', formData.clientStatus!));
    }

    return fields;
  }

  /// Builds contact information fields with nested structure
  List<MapEntry<String, String>> _buildContactFields(ClientFormData formData) {
    final fields = <MapEntry<String, String>>[
      MapEntry('contact[primary_contact_number]', formData.primaryContactNumber),
      MapEntry('contact[primary_contact_email]', formData.primaryContactEmail),
    ];

    if (formData.secondaryContactNumber != null &&
        formData.secondaryContactNumber!.isNotEmpty) {
      fields.add(
        MapEntry(
          'contact[secondary_contact_number]',
          formData.secondaryContactNumber!,
        ),
      );
    }

    if (formData.secondaryContactEmail != null &&
        formData.secondaryContactEmail!.isNotEmpty) {
      fields.add(
        MapEntry(
          'contact[secondary_contact_email]',
          formData.secondaryContactEmail!,
        ),
      );
    }

    return fields;
  }

  /// Builds banking information fields with nested structure
  List<MapEntry<String, String>> _buildBankingFields(ClientFormData formData) {
    final fields = <MapEntry<String, String>>[];

    if (formData.bankNameId != null) {
      fields.add(
        MapEntry('banking[bank_name_id]', formData.bankNameId.toString()),
      );
    }

    if (formData.bankIbanNumber != null &&
        formData.bankIbanNumber!.isNotEmpty) {
      fields.add(
        MapEntry('banking[bank_iban_number]', formData.bankIbanNumber!),
      );
    }

    return fields;
  }

  /// Adds document files to FormData
  Future<void> _addDocumentFiles(
    FormData dioFormData,
    List<ClientDocumentFile> documents,
  ) async {
    for (int i = 0; i < documents.length; i++) {
      final doc = documents[i];
      
      // Only process documents with actual files
      if (doc.file == null) {
        continue;
      }

      try {
        final multipartFile = await MultipartFile.fromFile(
          doc.file!.path,
          filename: doc.filePath.split('/').last,
        );

        dioFormData.files.add(
          MapEntry('documents[$i][file_path]', multipartFile),
        );

        dioFormData.fields.add(
          MapEntry('documents[$i][document_type]', doc.documentType),
        );
      } catch (e) {
        throw Exception(
          'Failed to process document file: ${doc.documentType}. Error: $e',
        );
      }
    }
  }
}

