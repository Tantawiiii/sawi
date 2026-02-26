import 'create_invoice_product_item_model.dart';

class CreateInvoiceRequestModel {
  final String? reference;
  final String? description;
  final int clientId;
  final String issueDate; // Format: "YYYY-MM-DD"
  final String? dueDate; // Format: "YYYY-MM-DD"
  final int? paymentTermId;
  final double? paidAmount;
  final String? paymentMethod;
  final String? referenceImage;
  final String type; // "new"
  final String? termsConditions;
  final String? notes;
  final List<CreateInvoiceProductItemModel> products;

  CreateInvoiceRequestModel({
    this.reference,
    this.description,
    required this.clientId,
    required this.issueDate,
    this.dueDate,
    this.paymentTermId,
    this.paidAmount,
    this.paymentMethod,
    this.referenceImage,
    required this.type,
    this.termsConditions,
    this.notes,
    required this.products,
  });

  Map<String, dynamic> toJson() {
    return {
      if (reference != null) 'reference': reference,
      if (description != null) 'description': description,
      'client_id': clientId,
      'issue_date': issueDate,
      if (dueDate != null) 'due_date': dueDate,
      if (paymentTermId != null) 'payment_term_id': paymentTermId,
      if (paidAmount != null) 'paid_amount': paidAmount,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (referenceImage != null) 'reference_image': referenceImage,
      'type': type,
      if (termsConditions != null) 'terms_conditions': termsConditions,
      if (notes != null) 'notes': notes,
      'products': products.map((p) => p.toJson()).toList(),
    };
  }
}

