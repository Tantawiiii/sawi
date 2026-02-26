import 'product_model.dart';

class ProductsListResponseModel {
  final bool success;
  final String message;
  final List<ProductModel> data;
  final ProductsPagination pagination;

  ProductsListResponseModel({
    required this.success,
    required this.message,
    required this.data,
    required this.pagination,
  });

  factory ProductsListResponseModel.fromJson(Map<String, dynamic> json) {
    return ProductsListResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      pagination: json['pagination'] != null
          ? ProductsPagination.fromJson(json['pagination'] as Map<String, dynamic>)
          : ProductsPagination.empty(),
    );
  }
}

class ProductsPagination {
  final int currentPage;
  final int? from;
  final int? to;
  final int? total;
  final int perPage;
  final int? lastPage;

  ProductsPagination({
    required this.currentPage,
    this.from,
    this.to,
    this.total,
    required this.perPage,
    this.lastPage,
  });

  factory ProductsPagination.fromJson(Map<String, dynamic> json) {
    return ProductsPagination(
      currentPage: json['current_page'] as int? ?? 1,
      from: json['from'] as int?,
      to: json['to'] as int?,
      total: json['total'] as int?,
      perPage: json['per_page'] as int? ?? 10,
      lastPage: json['last_page'] as int?,
    );
  }

  factory ProductsPagination.empty() {
    return ProductsPagination(
      currentPage: 1,
      from: null,
      to: null,
      total: null,
      perPage: 10,
      lastPage: null,
    );
  }
}

