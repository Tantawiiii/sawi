import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/services/storage_service.dart';
import '../models/login_response_model.dart';

class LoginAuthRepository {
  final ApiService _apiService;
  final StorageService _storageService;

  LoginAuthRepository({
    required ApiService apiService,
    required StorageService storageService,
  }) : _apiService = apiService,
       _storageService = storageService;

  Future<LoginResponseModel> login({
    required String email,
    required String password,
    String lang = 'en',
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.login,
        queryParameters: {'lang': lang},
        data: {'email': email, 'password': password},
      );

      // Handle successful response (200)
      if (response.statusCode == 200 && response.data != null) {
        // Ensure response.data is a Map<String, dynamic>
        Map<String, dynamic> responseData;
        if (response.data is Map<String, dynamic>) {
          responseData = response.data as Map<String, dynamic>;
        } else if (response.data is Map) {
          // Convert Map<dynamic, dynamic> to Map<String, dynamic>
          responseData = Map<String, dynamic>.from(response.data as Map);
        } else {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'Invalid response format',
          );
        }

        final loginResponse = LoginResponseModel.fromJson(responseData);

        // Save tokens and user data only when 2FA is not required
        if (loginResponse.success &&
            !loginResponse.data.companyUser.twoFactorAuthentication) {
          await _storageService.saveAccessToken(
            loginResponse.data.accessToken,
          );
          await _storageService.saveRefreshToken(
            loginResponse.data.refreshToken,
          );
          await _storageService.saveUser(loginResponse.data.companyUser);

          // Set token in API service for immediate use
          _apiService.setAuthToken(loginResponse.data.accessToken);
        }

        return loginResponse;
      } else {
        // Handle error responses (422, 401, etc.)
        String errorMessage = 'Login failed';

        if (response.data != null) {
          try {
            // Convert response.data to Map<String, dynamic>
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              errorMessage = 'Login failed. Please check your credentials.';
              throw DioException(
                requestOptions: response.requestOptions,
                response: response,
                type: DioExceptionType.badResponse,
                error: errorMessage,
              );
            }

            // Extract error message from response
            if (errorData['message'] != null) {
              errorMessage = errorData['message'] as String;
            } else if (errorData['errors'] is Map) {
              final errors = errorData['errors'] as Map;
              // Get first error value (could be a list or string)
              final firstError = errors.values.first;
              if (firstError is List && firstError.isNotEmpty) {
                errorMessage = firstError.first.toString();
              } else if (firstError is String) {
                errorMessage = firstError;
              }
            }
          } catch (e) {
            // If parsing fails, use default message
            if (e is DioException) rethrow;
            errorMessage = 'Login failed. Please check your credentials.';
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
        requestOptions: RequestOptions(path: '/login'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> logout() async {
    await _storageService.clearAuthData();
    _apiService.clearAuthToken();
  }
}
