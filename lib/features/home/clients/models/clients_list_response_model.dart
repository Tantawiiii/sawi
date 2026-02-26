import 'api_client_model.dart';

class ClientsListResponseModel {
  final bool success;
  final String message;
  final List<ApiClientModel> data;
  final ClientsPagination pagination;

  ClientsListResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.pagination,
  });

  factory ClientsListResponseModel.fromJson(Map<String, dynamic> json) {
    return ClientsListResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => ApiClientModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      pagination: json['pagination'] != null
          ? ClientsPagination.fromJson(json['pagination'] as Map<String, dynamic>)
          : ClientsPagination.empty(),
    );
  }
}

class ClientsPagination {
  final int currentPage;
  final int from;
  final int to;
  final int total;
  final int perPage;
  final int lastPage;

  ClientsPagination({
    required this.currentPage,
    required this.from,
    required this.to,
    required this.total,
    required this.perPage,
    required this.lastPage,
  });

  factory ClientsPagination.fromJson(Map<String, dynamic> json) {
    return ClientsPagination(
      currentPage: json['current_page'] as int? ?? 1,
      from: json['from'] as int? ?? 0,
      to: json['to'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
      perPage: json['per_page'] as int? ?? 10,
      lastPage: json['last_page'] as int? ?? 1,
    );
  }

  factory ClientsPagination.empty() {
    return ClientsPagination(
      currentPage: 1,
      from: 0,
      to: 0,
      total: 0,
      perPage: 10,
      lastPage: 1,
    );
  }
}

