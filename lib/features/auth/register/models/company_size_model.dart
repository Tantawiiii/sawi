import 'pagination_model.dart';

class CompanySizeModel {
  final int id;
  final String sizeNumber;

  CompanySizeModel({required this.id, required this.sizeNumber});

  factory CompanySizeModel.fromJson(Map<String, dynamic> json) {
    return CompanySizeModel(
      id: json['id'] as int,
      sizeNumber: json['size_number'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'size_number': sizeNumber};
  }
}

class CompanySizesResponseModel {
  final bool success;
  final String message;
  final List<CompanySizeModel> data;
  final PaginationModel? pagination;

  CompanySizesResponseModel({
    required this.success,
    required this.message,
    required this.data,
    this.pagination,
  });

  factory CompanySizesResponseModel.fromJson(Map<String, dynamic> json) {
    return CompanySizesResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map(
            (item) => CompanySizeModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
    );
  }
}
