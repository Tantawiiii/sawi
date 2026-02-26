class ProductSettingsModel {
  final int id;
  final int companyId;
  final bool repeatedSerialNumber;
  final bool repeatedBarcode;
  final List<String> barcodeItems;
  final String createdAt;
  final String updatedAt;
  final ProductSettingsCompany? company;

  ProductSettingsModel({
    required this.id,
    required this.companyId,
    required this.repeatedSerialNumber,
    required this.repeatedBarcode,
    required this.barcodeItems,
    required this.createdAt,
    required this.updatedAt,
    this.company,
  });

  factory ProductSettingsModel.fromJson(Map<String, dynamic> json) {
    final data = json;

    return ProductSettingsModel(
      id: (data['id'] as num?)?.toInt() ?? 0,
      companyId: (data['company_id'] as num?)?.toInt() ?? 0,
      repeatedSerialNumber: data['repeated_serial_number'] == 1 ||
          data['repeated_serial_number'] == true,
      repeatedBarcode: data['repeated_barcode'] == 1 ||
          data['repeated_barcode'] == true,
      barcodeItems: (data['barcode_items'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          <String>[],
      createdAt: data['created_at'] as String? ?? '',
      updatedAt: data['updated_at'] as String? ?? '',
      company: data['company'] != null
          ? ProductSettingsCompany.fromJson(
              data['company'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_id': companyId,
      'repeated_serial_number': repeatedSerialNumber ? 1 : 0,
      'repeated_barcode': repeatedBarcode ? 1 : 0,
      'barcode_items': barcodeItems,
      'created_at': createdAt,
      'updated_at': updatedAt,
      if (company != null) 'company': company!.toJson(),
    };
  }
}

class ProductSettingsCompany {
  final int id;
  final String nameEn;
  final String nameAr;

  ProductSettingsCompany({
    required this.id,
    required this.nameEn,
    required this.nameAr,
  });

  factory ProductSettingsCompany.fromJson(Map<String, dynamic> json) {
    return ProductSettingsCompany(
      id: (json['id'] as num?)?.toInt() ?? 0,
      nameEn: json['name_en'] as String? ?? '',
      nameAr: json['name_ar'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_en': nameEn,
      'name_ar': nameAr,
    };
  }
}


