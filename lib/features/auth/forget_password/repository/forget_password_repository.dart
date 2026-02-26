import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';

class ForgetPasswordRepository {
  final ApiService _apiService;

  ForgetPasswordRepository({
    required ApiService apiService,
  }) : _apiService = apiService;

  Future<Map<String, dynamic>> sendOtp({
    required String email,
    String lang = 'en',
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.forgetPassword,
        queryParameters: {'lang': lang},
        data: {'email': email},
      );

      // Handle successful response (200)
      if (response.statusCode == 200 && response.data != null) {
        // Convert response.data to Map<String, dynamic>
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

        return responseData;
      } else {
        // Handle error responses (422, 401, etc.)
        String errorMessage = 'Failed to send OTP';
        
        if (response.data != null) {
          try {
            // Convert response.data to Map<String, dynamic>
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              errorMessage = 'Failed to send OTP. Please try again.';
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
            errorMessage = 'Failed to send OTP. Please try again.';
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
        requestOptions: RequestOptions(path: '/forgot-password'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

