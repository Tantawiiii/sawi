class InvoiceProductItemModel {
  final int itemId;
  final int invoiceId;
  final int productId;
  final String productNameAr;
  final String productNameEn;
  final String? description;
  final int quantity;
  final double unitPrice;
  final double discount;
  final String discountType;
  final double totalBeforeTax;
  final double taxPercentage;
  final double taxValue;
  final double total;
  final DateTime createdAt;
  final DateTime updatedAt;

  InvoiceProductItemModel({
    required this.itemId,
    required this.invoiceId,
    required this.productId,
    required this.productNameAr,
    required this.productNameEn,
    this.description,
    required this.quantity,
    required this.unitPrice,
    required this.discount,
    required this.discountType,
    required this.totalBeforeTax,
    required this.taxPercentage,
    required this.taxValue,
    required this.total,
    required this.createdAt,
    required this.updatedAt,
  });

  factory InvoiceProductItemModel.fromJson(Map<String, dynamic> json) {
    return InvoiceProductItemModel(
      itemId: (json['item_id'] as num?)?.toInt() ?? 0,
      invoiceId: (json['invoice_id'] as num?)?.toInt() ?? 0,
      productId: (json['product_id'] as num?)?.toInt() ?? 0,
      productNameAr: json['product_name_ar'] as String? ?? '',
      productNameEn: json['product_name_en'] as String? ?? '',
      description: json['description'] as String?,
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      unitPrice: _parseDouble(json['unit_price']),
      discount: _parseDouble(json['discount']),
      discountType: json['discount_type'] as String? ?? 'percentage',
      totalBeforeTax: _parseDouble(json['total_before_tax']),
      taxPercentage: _parseDouble(json['tax_percentage']),
      taxValue: _parseDouble(json['tax_value']),
      total: _parseDouble(json['total']),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }

  static double _parseDouble(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }
}

