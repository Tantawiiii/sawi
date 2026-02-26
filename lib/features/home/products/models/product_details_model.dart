import 'product_model.dart';

class ProductDetailsModel {
  final int id;
  final String name;
  final String nameEn;
  final String nameAr;
  final String serialNumber;
  final String? description;
  final String descriptionEn;
  final String descriptionAr;
  final String unitPrice;
  final String? barcodeText;
  final String? barcodeImage;
  final String? company;
  final String? unitMeasure;
  final int? unitMeasureId;
  final String? productType;
  final int? productTypeId;
  final TaxSetting? taxSetting;
  final int? taxSettingId;
  final bool isActive;

  ProductDetailsModel({
    required this.id,
    required this.name,
    required this.nameEn,
    required this.nameAr,
    required this.serialNumber,
    this.description,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.unitPrice,
    this.barcodeText,
    this.barcodeImage,
    this.company,
    this.unitMeasure,
    this.unitMeasureId,
    this.productType,
    this.productTypeId,
    this.taxSetting,
    this.taxSettingId,
    required this.isActive,
  });

  static String _companyFromJson(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is Map<String, dynamic>) {
      return value['name_en'] as String? ?? value['name_ar'] as String? ?? '';
    }
    return value.toString();
  }

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    final nameRaw = json['name'];
    String nameEn = '';
    String nameAr = '';
    if (nameRaw is Map<String, dynamic>) {
      nameEn = nameRaw['name_en'] as String? ?? '';
      nameAr = nameRaw['name_ar'] as String? ?? '';
    } else if (nameRaw is String) {
      nameEn = nameRaw;
      nameAr = nameRaw;
    }
    final name = nameEn.isNotEmpty ? nameEn : nameAr;

    final descRaw = json['description'];
    String descriptionEn = '';
    String descriptionAr = '';
    if (descRaw is Map<String, dynamic>) {
      descriptionEn = descRaw['description_en'] as String? ?? '';
      descriptionAr = descRaw['description_ar'] as String? ?? '';
    } else if (descRaw is String) {
      descriptionEn = descRaw;
      descriptionAr = descRaw;
    }
    final description = descriptionEn.isNotEmpty ? descriptionEn : descriptionAr;
    final descriptionFinal =
        description.isEmpty && descriptionAr.isEmpty ? null : description;

    final unitMeasureRaw = json['unit_measure'];
    String? unitMeasure;
    int? unitMeasureId;
    if (unitMeasureRaw is Map<String, dynamic>) {
      unitMeasureId = (unitMeasureRaw['unit_measure_id'] as num?)?.toInt();
      unitMeasure = unitMeasureRaw['name_en'] as String? ??
          unitMeasureRaw['name_ar'] as String?;
    } else if (unitMeasureRaw is String) {
      unitMeasure = unitMeasureRaw;
    }

    final productTypeRaw = json['product_type'];
    String? productType;
    int? productTypeId;
    if (productTypeRaw is Map<String, dynamic>) {
      productTypeId = (productTypeRaw['product_type_id'] as num?)?.toInt();
      productType = productTypeRaw['name_en'] as String? ??
          productTypeRaw['name_ar'] as String?;
    } else if (productTypeRaw is String) {
      productType = productTypeRaw;
    }

    final taxSettingRaw = json['tax_setting'];
    TaxSetting? taxSetting;
    int? taxSettingId;
    if (taxSettingRaw is Map<String, dynamic>) {
      taxSettingId = (taxSettingRaw['tax_setting_id'] as num?)?.toInt();
      taxSetting = TaxSetting.fromJson(taxSettingRaw);
    }

    final company = json['company'] != null
        ? _companyFromJson(json['company'])
        : null;

    return ProductDetailsModel(
      id: json['id'] as int? ?? 0,
      name: name,
      nameEn: nameEn,
      nameAr: nameAr,
      serialNumber: json['serial_number'] as String? ?? '',
      description: descriptionFinal,
      descriptionEn: descriptionEn,
      descriptionAr: descriptionAr,
      unitPrice: json['unit_price'] as String? ?? '0',
      barcodeText: json['barcode_text'] as String?,
      barcodeImage: json['barcode_image'] as String?,
      company: company,
      unitMeasure: unitMeasure,
      unitMeasureId: unitMeasureId,
      productType: productType,
      productTypeId: productTypeId,
      taxSetting: taxSetting,
      taxSettingId: taxSettingId,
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

  double get priceAsDouble {
    return double.tryParse(unitPrice) ?? 0.0;
  }
}
