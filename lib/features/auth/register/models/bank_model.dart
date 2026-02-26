import 'pagination_model.dart';

class BankModel {
  final int id;
  final String name;

  BankModel({
    required this.id,
    required this.name,
  });

  factory BankModel.fromJson(Map<String, dynamic> json) {
    return BankModel(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id'].toString()) ?? 0,
      name: (json['name'] as String?) ?? 
            (json['name_en'] as String?) ?? 
            (json['name_ar'] as String?) ?? 
            '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class BanksResponseModel {
  final bool success;
  final String message;
  final List<BankModel> data;
  final PaginationModel? pagination;

  BanksResponseModel({
    required this.success,
    required this.message,
    required this.data,
    this.pagination,
  });

  factory BanksResponseModel.fromJson(Map<String, dynamic> json) {
    return BanksResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((item) => BankModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] != null
          ? PaginationModel.fromJson(json['pagination'] as Map<String, dynamic>)
          : null,
    );
  }
}

