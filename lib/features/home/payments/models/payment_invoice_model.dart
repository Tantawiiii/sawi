class PaymentInvoiceModel {
  final String id;
  final String referenceNumber;
  final String clientName;
  final DateTime issueDate;
  final double amount;
  final String status;

  PaymentInvoiceModel({
    required this.id,
    required this.referenceNumber,
    required this.clientName,
    required this.issueDate,
    required this.amount,
    required this.status,
  });

  factory PaymentInvoiceModel.fromJson(Map<String, dynamic> json) {
    return PaymentInvoiceModel(
      id: json['id'] as String? ?? '',
      referenceNumber: json['reference_number'] as String? ??
          json['referenceNumber'] as String? ??
          '',
      clientName: json['client_name'] as String? ??
          json['clientName'] as String? ??
          '',
      issueDate: json['issue_date'] != null
          ? DateTime.parse(json['issue_date'] as String)
          : json['issueDate'] != null
              ? DateTime.parse(json['issueDate'] as String)
              : DateTime.now(),
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'reference_number': referenceNumber,
      'client_name': clientName,
      'issue_date': issueDate.toIso8601String(),
      'amount': amount,
      'status': status,
    };
  }

  PaymentInvoiceModel copyWith({
    String? id,
    String? referenceNumber,
    String? clientName,
    DateTime? issueDate,
    double? amount,
    String? status,
  }) {
    return PaymentInvoiceModel(
      id: id ?? this.id,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      clientName: clientName ?? this.clientName,
      issueDate: issueDate ?? this.issueDate,
      amount: amount ?? this.amount,
      status: status ?? this.status,
    );
  }
}

