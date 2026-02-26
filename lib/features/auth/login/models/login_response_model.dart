import 'company_user_model.dart';

class LoginResponseModel {
  final bool success;
  final String message;
  final LoginDataModel data;

  LoginResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: LoginDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.toJson(),
    };
  }
}

class LoginDataModel {
  final String message;
  final CompanyUserModel companyUser;
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final String expiresIn;

  LoginDataModel({
    required this.message,
    required this.companyUser,
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
  });

  factory LoginDataModel.fromJson(Map<String, dynamic> json) {
    return LoginDataModel(
      message: json['message'] as String,
      companyUser: CompanyUserModel.fromJson(
        json['company_user'] as Map<String, dynamic>,
      ),
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
      tokenType: json['token_type'] as String,
      expiresIn: json['expires_in'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'company_user': companyUser.toJson(),
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'token_type': tokenType,
      'expires_in': expiresIn,
    };
  }
}

