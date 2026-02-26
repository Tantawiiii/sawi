import 'package:dio/dio.dart';

import 'package:sawi/core/network/api_constants.dart';
import 'package:sawi/core/network/api_service.dart';
import '../models/user_profile_model.dart';

class UserSettingsRepository {
  final ApiService _apiService;

  UserSettingsRepository({required ApiService apiService})
      : _apiService = apiService;

  Future<UserProfileResponseModel> getProfile() async {
    try {
      final response = await _apiService.get(
        ApiConstants.companyUserProfile,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData;
        if (response.data is Map<String, dynamic>) {
          responseData = response.data as Map<String, dynamic>;
        } else if (response.data is Map) {
          responseData = Map<String, dynamic>.from(response.data as Map);
        } else {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'Invalid response format',
          );
        }

        return UserProfileResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch user profile';
        if (response.data != null) {
          try {
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              errorData = {};
            }

            if (errorData['message'] != null) {
              errorMessage = errorData['message'] as String;
            }
          } catch (e) {
            // Use default message
          }
        }

        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: errorMessage,
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.companyUserProfile),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<UserProfileResponseModel> updateProfile({
    required int userId,
    required UpdateUserProfileRequest request,
  }) async {
    try {
      final response = await _apiService.put(
        '${ApiConstants.companyUsers}/$userId',
        data: request.toJson(),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData;
        if (response.data is Map<String, dynamic>) {
          responseData = response.data as Map<String, dynamic>;
        } else if (response.data is Map) {
          responseData = Map<String, dynamic>.from(response.data as Map);
        } else {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'Invalid response format',
          );
        }

        return UserProfileResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to update user profile';
        if (response.data != null) {
          try {
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              errorData = {};
            }

            if (errorData['message'] != null) {
              errorMessage = errorData['message'] as String;
            }
          } catch (e) {
            // Use default message
          }
        }

        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: errorMessage,
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(
          path: '${ApiConstants.companyUsers}/$userId',
        ),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<Confirm2FAResponseModel> confirm2FA({
    required Confirm2FARequest request,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.confirm2FA,
        data: request.toJson(),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseData;
        if (response.data is Map<String, dynamic>) {
          responseData = response.data as Map<String, dynamic>;
        } else if (response.data is Map) {
          responseData = Map<String, dynamic>.from(response.data as Map);
        } else {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'Invalid response format',
          );
        }

        return Confirm2FAResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to confirm 2FA';
        if (response.data != null) {
          try {
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              errorData = {};
            }

            if (errorData['message'] != null) {
              errorMessage = errorData['message'] as String;
            }
          } catch (e) {
            // Use default message
          }
        }

        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: errorMessage,
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.confirm2FA),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

