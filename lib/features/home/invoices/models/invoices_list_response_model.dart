import 'invoice_model.dart';

class InvoicesListResponseModel {
  final bool success;
  final String message;
  final List<InvoiceModel> data;
  final PaginationModel pagination;

  InvoicesListResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.pagination,
  });

  factory InvoicesListResponseModel.fromJson(Map<String, dynamic> json) {
    final paginationJson = json['pagination'];
    return InvoicesListResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => InvoiceModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      pagination: paginationJson is Map<String, dynamic>
          ? PaginationModel.fromJson(paginationJson)
          : PaginationModel(currentPage: 1, from: 0, to: 0, total: 0, perPage: 10, lastPage: 1),
    );
  }
}

class PaginationModel {
  final int currentPage;
  final int from;
  final int to;
  final int total;
  final int perPage;
  final int lastPage;

  PaginationModel({
    required this.currentPage,
    required this.from,
    required this.to,
    required this.total,
    required this.perPage,
    required this.lastPage,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      currentPage: (json['current_page'] as num?)?.toInt() ?? 1,
      from: (json['from'] as num?)?.toInt() ?? 0,
      to: (json['to'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
      perPage: (json['per_page'] as num?)?.toInt() ?? 10,
      lastPage: (json['last_page'] as num?)?.toInt() ?? 1,
    );
  }
}

