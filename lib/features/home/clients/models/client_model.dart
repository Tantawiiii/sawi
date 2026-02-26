enum ClientStatus {
  pending,
  paid,
}

class ClientModel {
  final String id;
  final String clientId;
  final String companyName;
  final String email;
  final String phone;
  final String? taxNumber;
  final String? referenceNumber;
  final double totalBalance;
  final int latePayments;
  final ClientStatus status;

  ClientModel({
    required this.id,
    required this.clientId,
    required this.companyName,
    required this.email,
    required this.phone,
    this.taxNumber,
    this.referenceNumber,
    required this.totalBalance,
    required this.latePayments,
    required this.status,
  });

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'] as String? ?? '',
      clientId: json['client_id'] as String? ?? json['clientId'] as String? ?? '',
      companyName: json['company_name'] as String? ??
          json['companyName'] as String? ??
          '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      taxNumber: json['tax_number'] as String? ?? json['taxNumber'] as String?,
      referenceNumber: json['reference_number'] as String? ??
          json['referenceNumber'] as String?,
      totalBalance: (json['total_balance'] as num?)?.toDouble() ??
          (json['totalBalance'] as num?)?.toDouble() ??
          0.0,
      latePayments: json['late_payments'] as int? ??
          json['latePayments'] as int? ??
          0,
      status: _parseStatus(json['status'] as String?),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'client_id': clientId,
      'company_name': companyName,
      'email': email,
      'phone': phone,
      if (taxNumber != null) 'tax_number': taxNumber,
      if (referenceNumber != null) 'reference_number': referenceNumber,
      'total_balance': totalBalance,
      'late_payments': latePayments,
      'status': _statusToString(status),
    };
  }

  static ClientStatus _parseStatus(String? status) {
    if (status == null) return ClientStatus.pending;
    switch (status.toLowerCase()) {
      case 'paid':
        return ClientStatus.paid;
      case 'pending':
      default:
        return ClientStatus.pending;
    }
  }

  static String _statusToString(ClientStatus status) {
    switch (status) {
      case ClientStatus.paid:
        return 'paid';
      case ClientStatus.pending:
        return 'pending';
    }
  }

  String get initials {
    final words = companyName.split(' ');
    if (words.length >= 2) {
      return '${words[0][0]}${words[1][0]}'.toUpperCase();
    }
    return companyName.length >= 2
        ? companyName.substring(0, 2).toUpperCase()
        : companyName.toUpperCase();
  }

  ClientModel copyWith({
    String? id,
    String? clientId,
    String? companyName,
    String? email,
    String? phone,
    String? taxNumber,
    String? referenceNumber,
    double? totalBalance,
    int? latePayments,
    ClientStatus? status,
  }) {
    return ClientModel(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      companyName: companyName ?? this.companyName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      taxNumber: taxNumber ?? this.taxNumber,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      totalBalance: totalBalance ?? this.totalBalance,
      latePayments: latePayments ?? this.latePayments,
      status: status ?? this.status,
    );
  }
}

