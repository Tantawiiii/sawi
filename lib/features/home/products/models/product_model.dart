class ProductModel {
  final int id;
  final String name;
  final String serialNumber;
  final String? description;
  final String unitPrice;
  final String? barcodeText;
  final String? barcodeImage;
  final String? company;
  final String? unitMeasure;
  final String? productType;
  final TaxSetting? taxSetting;
  final bool isActive;

  ProductModel({
    required this.id,
    required this.name,
    required this.serialNumber,
    this.description,
    required this.unitPrice,
    this.barcodeText,
    this.barcodeImage,
    this.company,
    this.unitMeasure,
    this.productType,
    this.taxSetting,
    required this.isActive,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      serialNumber: json['serial_number'] as String? ?? '',
      description: json['description'] as String?,
      unitPrice: json['unit_price'] as String? ?? '0',
      barcodeText: json['barcode_text'] as String?,
      barcodeImage: json['barcode_image'] as String?,
      company: json['company'] as String?,
      unitMeasure: json['unit_measure'] as String?,
      productType: json['product_type'] as String?,
      taxSetting: json['tax_setting'] != null
          ? TaxSetting.fromJson(json['tax_setting'] as Map<String, dynamic>)
          : null,
      isActive: json['is_active'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'serial_number': serialNumber,
      if (description != null) 'description': description,
      'unit_price': unitPrice,
      if (barcodeText != null) 'barcode_text': barcodeText,
      if (barcodeImage != null) 'barcode_image': barcodeImage,
      if (company != null) 'company': company,
      if (unitMeasure != null) 'unit_measure': unitMeasure,
      if (productType != null) 'product_type': productType,
      if (taxSetting != null) 'tax_setting': taxSetting!.toJson(),
      'is_active': isActive,
    };
  }

  ProductModel copyWith({
    int? id,
    String? name,
    String? serialNumber,
    String? description,
    String? unitPrice,
    String? barcodeText,
    String? barcodeImage,
    String? company,
    String? unitMeasure,
    String? productType,
    TaxSetting? taxSetting,
    bool? isActive,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      serialNumber: serialNumber ?? this.serialNumber,
      description: description ?? this.description,
      unitPrice: unitPrice ?? this.unitPrice,
      barcodeText: barcodeText ?? this.barcodeText,
      barcodeImage: barcodeImage ?? this.barcodeImage,
      company: company ?? this.company,
      unitMeasure: unitMeasure ?? this.unitMeasure,
      productType: productType ?? this.productType,
      taxSetting: taxSetting ?? this.taxSetting,
      isActive: isActive ?? this.isActive,
    );
  }

  double get priceAsDouble {
    return double.tryParse(unitPrice) ?? 0.0;
  }
}

class TaxSetting {
  final String name;
  final int percentage;

  TaxSetting({
    required this.name,
    required this.percentage,
  });

  factory TaxSetting.fromJson(Map<String, dynamic> json) {
    final nameRaw = json['name'];
    final String name;
    if (nameRaw is Map<String, dynamic>) {
      name = nameRaw['name_en'] as String? ?? nameRaw['name_ar'] as String? ?? '';
    } else {
      name = nameRaw as String? ?? '';
    }
    return TaxSetting(
      name: name,
      percentage: json['percentage'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'percentage': percentage,
    };
  }
}

