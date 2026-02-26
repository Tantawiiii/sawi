import '../models/client_form_data.dart';

/// Mapper class for converting ClientFormData to different formats
/// Used for API requests that require different data structures
class ClientFormDataMapper {
  /// Converts [ClientFormData] to Map format for JSON requests (e.g., update)
  /// Uses nested structure for contact and banking
  static Map<String, dynamic> toMap(ClientFormData formData) {
    final data = <String, dynamic>{
      'client_name': formData.clientName,
      'company_legal_name_ar': formData.companyLegalNameAr,
      'company_legal_name_en': formData.companyLegalNameEn,
      'tax_number': formData.taxNumber,
      'street_address_1': formData.streetAddress1,
      'street_address_2': formData.streetAddress2 ?? '',
      if (formData.cityId != null) 'city_id': formData.cityId,
      if (formData.isCompany != null) 'is_company': formData.isCompany,
      if (formData.website != null && formData.website!.isNotEmpty)
        'website': formData.website,
      if (formData.companyNationalAddress != null &&
          formData.companyNationalAddress!.isNotEmpty)
        'company_national_address': formData.companyNationalAddress,
      if (formData.clientStatus != null) 'client_status': formData.clientStatus,
      'contact': {
        'primary_contact_number': formData.primaryContactNumber,
        'primary_contact_email': formData.primaryContactEmail,
        if (formData.secondaryContactNumber != null &&
            formData.secondaryContactNumber!.isNotEmpty)
          'secondary_contact_number': formData.secondaryContactNumber,
        if (formData.secondaryContactEmail != null &&
            formData.secondaryContactEmail!.isNotEmpty)
          'secondary_contact_email': formData.secondaryContactEmail,
      },
      if (formData.bankNameId != null || formData.bankIbanNumber != null)
        'banking': {
          if (formData.bankNameId != null) 'bank_name_id': formData.bankNameId,
          if (formData.bankIbanNumber != null && formData.bankIbanNumber!.isNotEmpty)
            'bank_iban_number': formData.bankIbanNumber,
        },
      if (formData.documents.isNotEmpty)
        'documents': formData.documents
            .where((doc) =>
                doc.documentType.isNotEmpty && doc.file != null)
            .map((doc) {
              return {
                'document_type': doc.documentType,
                if (doc.filePath.isNotEmpty) 'file_path': doc.filePath,
              };
            })
            .toList(),
    };

    return data;
  }
}

