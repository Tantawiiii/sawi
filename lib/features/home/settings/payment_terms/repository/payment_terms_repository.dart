import 'package:dio/dio.dart';

import 'package:sawi/core/network/api_constants.dart';
import 'package:sawi/core/network/api_service.dart';
import '../models/payment_term_model.dart';

class PaymentTermsRepository {
  final ApiService _apiService;

  PaymentTermsRepository({required ApiService apiService})
      : _apiService = apiService;

  Future<PaymentTermsResponseModel> getPaymentTerms({
    int perPage = 4,
    int page = 1,
    int? isActive,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.paymentTerms,
        queryParameters: {
          'per_page': perPage,
          'page': page,
          if (isActive != null) 'is_active': isActive,
        },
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

        return PaymentTermsResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch payment terms';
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
        requestOptions: RequestOptions(path: ApiConstants.paymentTerms),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<PaymentTerm> createPaymentTerm({
    required CreatePaymentTermRequest request,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.paymentTerms,
        data: request.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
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

        // Check if response has data field
        if (responseData['data'] != null) {
          return PaymentTerm.fromJson(
              responseData['data'] as Map<String, dynamic>);
        } else {
          // If no data field, assume the response itself is the payment term
          return PaymentTerm.fromJson(responseData);
        }
      } else {
        String errorMessage = 'Failed to create payment term';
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
        requestOptions: RequestOptions(path: ApiConstants.paymentTerms),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<PaymentTerm> updatePaymentTerm({
    required int paymentTermId,
    required UpdatePaymentTermRequest request,
  }) async {
    try {
      final response = await _apiService.post(
        '${ApiConstants.paymentTerms}/$paymentTermId',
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

        // Check if response has data field
        if (responseData['data'] != null) {
          return PaymentTerm.fromJson(
              responseData['data'] as Map<String, dynamic>);
        } else {
          // If no data field, assume the response itself is the payment term
          return PaymentTerm.fromJson(responseData);
        }
      } else {
        String errorMessage = 'Failed to update payment term';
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
        requestOptions:
            RequestOptions(path: '${ApiConstants.paymentTerms}/$paymentTermId'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> deletePaymentTerm({required int paymentTermId}) async {
    try {
      final response = await _apiService.delete(
        '${ApiConstants.paymentTerms}/$paymentTermId',
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        String errorMessage = 'Failed to delete payment term';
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
        requestOptions:
            RequestOptions(path: '${ApiConstants.paymentTerms}/$paymentTermId'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

