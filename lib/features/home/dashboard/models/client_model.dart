enum ClientPaymentStatus {
  overdue,
  pending,
  paid,
}

class ClientModel {
  final String id;
  final String companyName;
  final double amount;
  final ClientPaymentStatus status;
  final DateTime? dueDate;
  final DateTime? createdAt;

  ClientModel({
    required this.id,
    required this.companyName,
    required this.amount,
    required this.status,
    this.dueDate,
    this.createdAt,
  });

  // Factory constructor for JSON deserialization
  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'] as String? ?? '',
      companyName: json['company_name'] as String? ?? json['companyName'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      status: _parseStatus(json['status'] as String?),
      dueDate: json['due_date'] != null
          ? DateTime.parse(json['due_date'] as String)
          : json['dueDate'] != null
              ? DateTime.parse(json['dueDate'] as String)
              : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : json['createdAt'] != null
              ? DateTime.parse(json['createdAt'] as String)
              : null,
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_name': companyName,
      'amount': amount,
      'status': _statusToString(status),
      if (dueDate != null) 'due_date': dueDate!.toIso8601String(),
      if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
    };
  }

  // Helper method to parse status from string
  static ClientPaymentStatus _parseStatus(String? status) {
    if (status == null) return ClientPaymentStatus.pending;
    switch (status.toLowerCase()) {
      case 'overdue':
        return ClientPaymentStatus.overdue;
      case 'paid':
        return ClientPaymentStatus.paid;
      case 'pending':
      default:
        return ClientPaymentStatus.pending;
    }
  }

  // Helper method to convert status to string
  static String _statusToString(ClientPaymentStatus status) {
    switch (status) {
      case ClientPaymentStatus.overdue:
        return 'overdue';
      case ClientPaymentStatus.paid:
        return 'paid';
      case ClientPaymentStatus.pending:
        return 'pending';
    }
  }

  // Copy with method for immutability
  ClientModel copyWith({
    String? id,
    String? companyName,
    double? amount,
    ClientPaymentStatus? status,
    DateTime? dueDate,
    DateTime? createdAt,
  }) {
    return ClientModel(
      id: id ?? this.id,
      companyName: companyName ?? this.companyName,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      dueDate: dueDate ?? this.dueDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

