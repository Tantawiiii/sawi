import 'invoice_product_item_model.dart';

class EditInvoiceProductItemModel {
  final int? itemId;
  final int productId;
  final int quantity;
  final double discount;
  final String discountType;
  final double unitPrice;
  final String? productNameAr;
  final String? productNameEn;

  EditInvoiceProductItemModel({
    this.itemId,
    required this.productId,
    required this.quantity,
    this.discount = 0,
    this.discountType = 'percentage',
    required this.unitPrice,
    this.productNameAr,
    this.productNameEn,
  });

  factory EditInvoiceProductItemModel.fromInvoiceProductItem(
    InvoiceProductItemModel item,
  ) {
    return EditInvoiceProductItemModel(
      itemId: item.itemId,
      productId: item.productId,
      quantity: item.quantity,
      discount: item.discount,
      discountType: item.discountType,
      unitPrice: item.unitPrice,
      productNameAr: item.productNameAr.isNotEmpty ? item.productNameAr : null,
      productNameEn: item.productNameEn.isNotEmpty ? item.productNameEn : null,
    );
  }

  Map<String, dynamic> toApiJson() {
    final map = <String, dynamic>{
      'product_id': productId,
      'quantity': quantity,
      'discount': discount,
      'discount_type': discountType,
    };
    if (itemId != null) {
      map['item_id'] = itemId;
    }
    return map;
  }

  EditInvoiceProductItemModel copyWith({
    int? itemId,
    int? productId,
    int? quantity,
    double? discount,
    String? discountType,
    double? unitPrice,
    String? productNameAr,
    String? productNameEn,
  }) {
    return EditInvoiceProductItemModel(
      itemId: itemId ?? this.itemId,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      discount: discount ?? this.discount,
      discountType: discountType ?? this.discountType,
      unitPrice: unitPrice ?? this.unitPrice,
      productNameAr: productNameAr ?? this.productNameAr,
      productNameEn: productNameEn ?? this.productNameEn,
    );
  }
}
