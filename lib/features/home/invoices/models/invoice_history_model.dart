class InvoiceHistoryModel {
  final int id;
  final int invoiceId;
  final String? notes;
  final String actionType;
  final int actionBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  InvoiceHistoryModel({
    required this.id,
    required this.invoiceId,
    this.notes,
    required this.actionType,
    required this.actionBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory InvoiceHistoryModel.fromJson(Map<String, dynamic> json) {
    // Handle action_by which can be either a Map or a number
    int actionByValue = 0;
    final actionByData = json['action_by'];
    if (actionByData != null) {
      if (actionByData is Map<String, dynamic>) {
        // Extract id from the action_by map
        actionByValue = (actionByData['id'] as num?)?.toInt() ?? 0;
      } else if (actionByData is num) {
        actionByValue = actionByData.toInt();
      }
    }

    return InvoiceHistoryModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      invoiceId: (json['invoice_id'] as num?)?.toInt() ?? 0,
      notes: json['notes'] as String?,
      actionType: json['action_type'] as String? ?? '',
      actionBy: actionByValue,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }
}

