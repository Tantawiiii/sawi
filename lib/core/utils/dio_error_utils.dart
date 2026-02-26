import 'package:dio/dio.dart';

/// Utility class for handling Dio errors across the app
class DioErrorUtils {
  DioErrorUtils._();

  /// Get user-friendly error message from DioExceptionType
  static String getErrorMessageFromType(DioExceptionType type) {
    switch (type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout. Please check your internet connection.';
      case DioExceptionType.sendTimeout:
        return 'Request timeout. Please try again.';
      case DioExceptionType.receiveTimeout:
        return 'Response timeout. Please try again.';
      case DioExceptionType.badResponse:
        return 'Invalid response from server.';
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.connectionError:
        return 'Connection error. Please check your internet connection.';
      case DioExceptionType.badCertificate:
        return 'SSL certificate error.';
      case DioExceptionType.unknown:
        return 'Network error. Please check your internet connection.';
    }
  }

  /// Extract error message from DioException
  /// Tries to get message from response data first, then falls back to error type
  static String extractErrorMessage(
    DioException exception, {
    String defaultMessage = 'An error occurred. Please try again.',
  }) {
    // Try to extract error message from response
    if (exception.response != null) {
      final data = exception.response?.data;
      if (data is Map<String, dynamic>) {
        final message = data['message'] as String? ??
            data['error'] as String? ??
            defaultMessage;
        if (message != defaultMessage) {
          return message;
        }
      }
    }

    // Use error field, message, or type description
    return exception.error?.toString() ??
        exception.message ??
        getErrorMessageFromType(exception.type);
  }

  /// Extract error message from any exception
  /// Handles both DioException and other exceptions
  static String getErrorMessage(
    dynamic exception, {
    String defaultMessage = 'An error occurred. Please try again.',
  }) {
    if (exception is DioException) {
      return extractErrorMessage(exception, defaultMessage: defaultMessage);
    } else {
      // Handle non-DioException errors
      return exception.toString().contains('Exception')
          ? exception.toString()
          : 'An unexpected error occurred: ${exception.toString()}';
    }
  }
}

