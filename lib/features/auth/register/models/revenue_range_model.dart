import 'pagination_model.dart';

class RevenueRangeModel {
  final int id;
  final String number;

  RevenueRangeModel({
    required this.id,
    required this.number,
  });

  factory RevenueRangeModel.fromJson(Map<String, dynamic> json) {
    return RevenueRangeModel(
      id: json['id'] as int,
      number: json['number'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'number': number,
    };
  }
}

class RevenueRangesResponseModel {
  final bool success;
  final String message;
  final List<RevenueRangeModel> data;
  final PaginationModel? pagination;

  RevenueRangesResponseModel({
    required this.success,
    required this.message,
    required this.data,
    this.pagination,
  });

  factory RevenueRangesResponseModel.fromJson(Map<String, dynamic> json) {
    return RevenueRangesResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((item) => RevenueRangeModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
    );
  }
}

