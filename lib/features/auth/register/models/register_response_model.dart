class RegisterResponseModel {
  final bool success;
  final String message;
  final RegisterDataModel? data;

  RegisterResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    return RegisterResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: json['data'] != null
          ? RegisterDataModel.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class RegisterDataModel {
  final Map<String, dynamic>? companyData;

  RegisterDataModel({
    this.companyData,
  });

  factory RegisterDataModel.fromJson(Map<String, dynamic> json) {
    return RegisterDataModel(
      companyData: json,
    );
  }

  Map<String, dynamic> toJson() {
    return companyData ?? {};
  }
}

