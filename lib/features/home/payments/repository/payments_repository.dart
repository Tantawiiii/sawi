import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/payments_list_response_model.dart';
import '../models/payment_model.dart';
import '../models/payments_statistics_response_model.dart';

class PaymentsRepository {
  final ApiService _apiService;

  PaymentsRepository({required ApiService apiService})
    : _apiService = apiService;

  Future<PaymentsListResponseModel> getPayments({
    String lang = 'en',
    int? page,
    int perPage = 10,
    String? invoiceReference,
    String? clientSearch,
    String? status,
    double? minValue,
    double? maxValue,
    DateTime? dateFrom,
    DateTime? dateTo,
  }) async {
    try {
      final queryParams = <String, dynamic>{'lang': lang, 'per_page': perPage};

      if (page != null) {
        queryParams['page'] = page;
      }

      if (invoiceReference != null && invoiceReference.isNotEmpty) {
        queryParams['invoice_reference'] = invoiceReference;
      }

      if (clientSearch != null && clientSearch.isNotEmpty) {
        queryParams['client_search'] = clientSearch;
      }

      if (status != null && status.isNotEmpty && status != 'All Status') {
        queryParams['status'] = status.toLowerCase();
      }

      if (minValue != null) {
        queryParams['min_value'] = minValue;
      }

      if (maxValue != null) {
        queryParams['max_value'] = maxValue;
      }

      if (dateFrom != null) {
        queryParams['date_from'] =
            '${dateFrom.year}-${dateFrom.month.toString().padLeft(2, '0')}-${dateFrom.day.toString().padLeft(2, '0')}';
      }

      if (dateTo != null) {
        queryParams['date_to'] =
            '${dateTo.year}-${dateTo.month.toString().padLeft(2, '0')}-${dateTo.day.toString().padLeft(2, '0')}';
      }

      final response = await _apiService.get(
        ApiConstants.payments,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200 && response.data != null) {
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

        return PaymentsListResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch payments';

        if (response.data != null) {
          try {
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              throw DioException(
                requestOptions: response.requestOptions,
                response: response,
                type: DioExceptionType.badResponse,
                error: errorMessage,
              );
            }

            if (errorData['message'] != null) {
              errorMessage = errorData['message'] as String;
            }
          } catch (e) {
            if (e is DioException) rethrow;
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
        requestOptions: RequestOptions(path: ApiConstants.payments),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<PaymentsListResponseModel> getArchivePayments({
    String lang = 'en',
    int? page,
    int perPage = 10,
  }) async {
    try {
      final queryParams = <String, dynamic>{'lang': lang, 'per_page': perPage};
      if (page != null) {
        queryParams['page'] = page;
      }

      final response = await _apiService.get(
        ApiConstants.archivePayments,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200 && response.data != null) {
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

        return PaymentsListResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch archived payments';
        if (response.data != null) {
          try {
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              throw DioException(
                requestOptions: response.requestOptions,
                response: response,
                type: DioExceptionType.badResponse,
                error: errorMessage,
              );
            }
            if (errorData['message'] != null) {
              errorMessage = errorData['message'] as String;
            }
          } catch (e) {
            if (e is DioException) rethrow;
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
        requestOptions: RequestOptions(path: ApiConstants.archivePayments),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<PaymentModel> getPaymentDetails({
    required int paymentId,
    String lang = 'en',
  }) async {
    try {
      final response = await _apiService.get(
        '${ApiConstants.payments}/$paymentId',
        queryParameters: {'lang': lang},
      );

      if (response.statusCode == 200 && response.data != null) {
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

        if (responseData['success'] == true && responseData['data'] != null) {
          return PaymentModel.fromJson(
            responseData['data'] as Map<String, dynamic>,
          );
        } else {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error:
                responseData['message'] as String? ??
                'Failed to fetch payment details',
          );
        }
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch payment details',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(
          path: '${ApiConstants.payments}/$paymentId',
        ),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> updatePaymentStatus({
    required int paymentId,
    required String status,
    String lang = 'en',
  }) async {
    try {
      final response = await _apiService.patch(
        '${ApiConstants.payments}/$paymentId/status',
        data: {'status': status},
        queryParameters: {'lang': lang},
      );

      if (response.statusCode != 200) {
        String errorMessage = 'Failed to update payment status';
        if (response.data != null) {
          try {
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              throw DioException(
                requestOptions: response.requestOptions,
                response: response,
                type: DioExceptionType.badResponse,
                error: errorMessage,
              );
            }

            if (errorData['message'] != null) {
              errorMessage = errorData['message'] as String;
            }
          } catch (e) {
            if (e is DioException) rethrow;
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
          path: '${ApiConstants.payments}/$paymentId/status',
        ),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> createPaymentTransaction({
    required int paymentId,
    required String paymentMethod,
    required double amountPaid,
    required DateTime paymentDate,
    bool isActive = true,
    String? notes,
    File? referenceImage,
    String lang = 'en',
  }) async {
    try {
      final formData = FormData();

      final paymentDateString =
          '${paymentDate.year}-${paymentDate.month.toString().padLeft(2, '0')}-${paymentDate.day.toString().padLeft(2, '0')}';

      formData.fields.addAll([
        MapEntry('payment_id', paymentId.toString()),
        MapEntry('payment_method', paymentMethod),
        MapEntry('amount_paid', amountPaid.toString()),
        MapEntry('payment_date', paymentDateString),
        MapEntry('is_active', isActive ? '1' : '0'),
        if (notes != null && notes.isNotEmpty) MapEntry('notes', notes),
      ]);

      if (referenceImage != null) {
        formData.files.add(
          MapEntry(
            'reference_image',
            await MultipartFile.fromFile(
              referenceImage.path,
              filename: referenceImage.path.split('/').last,
            ),
          ),
        );
      }

      final response = await _apiService.post(
        ApiConstants.paymentTransactions,
        queryParameters: {'lang': lang},
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          headers: {'Content-Type': 'multipart/form-data'},
        ),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        String errorMessage = 'Failed to create payment transaction';

        if (response.data != null) {
          try {
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              throw DioException(
                requestOptions: response.requestOptions,
                response: response,
                type: DioExceptionType.badResponse,
                error: errorMessage,
              );
            }

            if (errorData['message'] != null) {
              errorMessage = errorData['message'] as String;
            }
          } catch (e) {
            if (e is DioException) rethrow;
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
        requestOptions: RequestOptions(path: ApiConstants.paymentTransactions),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> deletePaymentTransaction({
    required int transactionId,
    String lang = 'en',
  }) async {
    try {
      final response = await _apiService.delete(
        '${ApiConstants.paymentTransactions}/$transactionId',
        queryParameters: {'lang': lang},
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        String errorMessage = 'Failed to delete payment transaction';

        if (response.data != null) {
          try {
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              throw DioException(
                requestOptions: response.requestOptions,
                response: response,
                type: DioExceptionType.badResponse,
                error: errorMessage,
              );
            }

            if (errorData['message'] != null) {
              errorMessage = errorData['message'] as String;
            }
          } catch (e) {
            if (e is DioException) rethrow;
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
          path: '${ApiConstants.paymentTransactions}/$transactionId',
        ),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<PaymentsStatisticsResponseModel> getPaymentsStatistics({
    String lang = 'en',
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.paymentsStatistics,
        queryParameters: {'lang': lang},
      );

      if (response.statusCode == 200 && response.data != null) {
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

        return PaymentsStatisticsResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch payment statistics';

        if (response.data != null) {
          try {
            Map<String, dynamic> errorData;
            if (response.data is Map<String, dynamic>) {
              errorData = response.data as Map<String, dynamic>;
            } else if (response.data is Map) {
              errorData = Map<String, dynamic>.from(response.data as Map);
            } else {
              throw DioException(
                requestOptions: response.requestOptions,
                response: response,
                type: DioExceptionType.badResponse,
                error: errorMessage,
              );
            }

            if (errorData['message'] != null) {
              errorMessage = errorData['message'] as String;
            }
          } catch (e) {
            if (e is DioException) rethrow;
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
        requestOptions: RequestOptions(path: ApiConstants.paymentsStatistics),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}
