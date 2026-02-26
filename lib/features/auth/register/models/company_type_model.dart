import 'pagination_model.dart';

class CompanyTypeModel {
  final int id;
  final String nameEn;
  final String? nameAr;

  CompanyTypeModel({
    required this.id,
    required this.nameEn,
    this.nameAr,
  });

  factory CompanyTypeModel.fromJson(Map<String, dynamic> json) {
    return CompanyTypeModel(
      id: json['id'] as int,
      nameEn: json['name_en'] as String,
      nameAr: json['name_ar'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_en': nameEn,
      'name_ar': nameAr,
    };
  }
}

class CompanyTypesResponseModel {
  final bool success;
  final String message;
  final List<CompanyTypeModel> data;
  final PaginationModel? pagination;

  CompanyTypesResponseModel({
    required this.success,
    required this.message,
    required this.data,
    this.pagination,
  });

  factory CompanyTypesResponseModel.fromJson(Map<String, dynamic> json) {
    return CompanyTypesResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((item) => CompanyTypeModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
    );
  }
}

