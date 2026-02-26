class InvoiceSettingsModel {
  final int id;
  final int companyId;
  final bool referenceCanChange;
  final String reference;
  final String nextReference;
  final String? termsConditions;
  final String? notes;
  final int numberOfDays;
  final String createdAt;
  final String updatedAt;

  InvoiceSettingsModel({
    required this.id,
    required this.companyId,
    required this.referenceCanChange,
    required this.reference,
    required this.nextReference,
    this.termsConditions,
    this.notes,
    required this.numberOfDays,
    required this.createdAt,
    required this.updatedAt,
  });

  factory InvoiceSettingsModel.fromJson(Map<String, dynamic> json) {
    return InvoiceSettingsModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      companyId: (json['company_id'] as num?)?.toInt() ?? 0,
      referenceCanChange: json['reference_can_change'] == 1 ||
          json['reference_can_change'] == true,
      reference: json['reference'] as String? ?? '',
      nextReference: json['next_reference'] as String? ?? '',
      termsConditions: json['terms_conditions'] as String?,
      notes: json['notes'] as String?,
      numberOfDays: (json['number_of_days'] as num?)?.toInt() ?? 30,
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_id': companyId,
      'reference_can_change': referenceCanChange ? 1 : 0,
      'reference': reference,
      'next_reference': nextReference,
      'terms_conditions': termsConditions,
      'notes': notes,
      'number_of_days': numberOfDays,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  InvoiceSettingsModel copyWith({
    int? id,
    int? companyId,
    bool? referenceCanChange,
    String? reference,
    String? nextReference,
    String? termsConditions,
    String? notes,
    int? numberOfDays,
    String? createdAt,
    String? updatedAt,
  }) {
    return InvoiceSettingsModel(
      id: id ?? this.id,
      companyId: companyId ?? this.companyId,
      referenceCanChange: referenceCanChange ?? this.referenceCanChange,
      reference: reference ?? this.reference,
      nextReference: nextReference ?? this.nextReference,
      termsConditions: termsConditions ?? this.termsConditions,
      notes: notes ?? this.notes,
      numberOfDays: numberOfDays ?? this.numberOfDays,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

