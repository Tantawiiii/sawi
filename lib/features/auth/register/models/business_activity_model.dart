import 'pagination_model.dart';

class BusinessActivityModel {
  final int id;
  final String name;

  BusinessActivityModel({
    required this.id,
    required this.name,
  });

  factory BusinessActivityModel.fromJson(Map<String, dynamic> json) {
    return BusinessActivityModel(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class BusinessActivitiesResponseModel {
  final bool success;
  final String message;
  final List<BusinessActivityModel> data;
  final PaginationModel? pagination;

  BusinessActivitiesResponseModel({
    required this.success,
    required this.message,
    required this.data,
    this.pagination,
  });

  factory BusinessActivitiesResponseModel.fromJson(Map<String, dynamic> json) {
    return BusinessActivitiesResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((item) => BusinessActivityModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
    );
  }
}

