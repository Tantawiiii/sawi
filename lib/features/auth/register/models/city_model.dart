import 'pagination_model.dart';

class CityModel {
  final int id;
  final String nameEn;
  final String? nameAr;
  final String? createdAt;
  final String? updatedAt;

  CityModel({
    required this.id,
    required this.nameEn,
    this.nameAr,
    this.createdAt,
    this.updatedAt,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id'].toString()) ?? 0,
      nameEn: json['name_en'] as String? ?? '',
      nameAr: json['name_ar'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name_en': nameEn,
      'name_ar': nameAr,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

class CitiesResponseModel {
  final bool success;
  final String message;
  final List<CityModel> data;
  final PaginationModel? pagination;

  CitiesResponseModel({
    required this.success,
    required this.message,
    required this.data,
    this.pagination,
  });

  factory CitiesResponseModel.fromJson(Map<String, dynamic> json) {
    return CitiesResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((item) => CityModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
    );
  }
}

