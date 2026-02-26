class UserProfileModel {
  final int id;
  final int companyId;
  final String firstName;
  final String lastName;
  final String email;
  final String role;
  final bool isActive;
  final bool twoFactorAuthentication;
  final String? lastLoginAt;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;

  UserProfileModel({
    required this.id,
    required this.companyId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    required this.isActive,
    required this.twoFactorAuthentication,
    this.lastLoginAt,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'] as int,
      companyId: json['company_id'] as int,
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: json['role'] as String? ?? '',
      isActive: json['is_active'] as bool? ?? false,
      twoFactorAuthentication:
          json['two_factor_authentication'] as bool? ?? false,
      lastLoginAt: json['last_login_at'] as String?,
      deletedAt: json['deleted_at'] as String?,
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company_id': companyId,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'role': role,
      'is_active': isActive,
      'two_factor_authentication': twoFactorAuthentication,
      'last_login_at': lastLoginAt,
      'deleted_at': deletedAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

class UserProfileResponseModel {
  final bool success;
  final String message;
  final UserProfileModel data;

  UserProfileResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory UserProfileResponseModel.fromJson(Map<String, dynamic> json) {
    return UserProfileResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: UserProfileModel.fromJson(
          json['data'] as Map<String, dynamic>),
    );
  }
}

class UpdateUserProfileRequest {
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? password;
  final String? passwordConfirmation;
  final bool? twoFactorAuthentication;

  UpdateUserProfileRequest({
    this.firstName,
    this.lastName,
    this.email,
    this.password,
    this.passwordConfirmation,
    this.twoFactorAuthentication,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    if (firstName != null) json['first_name'] = firstName;
    if (lastName != null) json['last_name'] = lastName;
    if (email != null) json['email'] = email;
    if (password != null) json['password'] = password;
    if (passwordConfirmation != null) {
      json['password_confirmation'] = passwordConfirmation;
    }
    if (twoFactorAuthentication != null) {
      json['two_factor_authentication'] = twoFactorAuthentication! ? 1 : 0;
    }
    return json;
  }
}

class Confirm2FARequest {
  final String code;

  Confirm2FARequest({required this.code});

  Map<String, dynamic> toJson() {
    return {'code': code};
  }
}

class Confirm2FAResponseModel {
  final bool success;
  final String message;
  final Map<String, dynamic>? data;

  Confirm2FAResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory Confirm2FAResponseModel.fromJson(Map<String, dynamic> json) {
    return Confirm2FAResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: json['data'] as Map<String, dynamic>?,
    );
  }
}

