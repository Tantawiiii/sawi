class CreateInvoiceProductItemModel {
  final int productId;
  final int quantity;
  final int taxSettingId;
  final double? discount;
  final String? discountType; // "fixed" or "percentage"

  CreateInvoiceProductItemModel({
    required this.productId,
    required this.quantity,
    required this.taxSettingId,
    this.discount,
    this.discountType,
  });

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'quantity': quantity,
      'tax_setting_id': taxSettingId,
      if (discount != null) 'discount': discount,
      if (discountType != null) 'discount_type': discountType,
    };
  }

  CreateInvoiceProductItemModel copyWith({
    int? productId,
    int? quantity,
    int? taxSettingId,
    double? discount,
    String? discountType,
  }) {
    return CreateInvoiceProductItemModel(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      taxSettingId: taxSettingId ?? this.taxSettingId,
      discount: discount ?? this.discount,
      discountType: discountType ?? this.discountType,
    );
  }
}

