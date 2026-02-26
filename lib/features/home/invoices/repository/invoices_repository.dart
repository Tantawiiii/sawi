import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/invoices_list_response_model.dart';

class InvoicesRepository {
  final ApiService _apiService;

  InvoicesRepository({required ApiService apiService})
    : _apiService = apiService;

  Future<InvoicesListResponseModel> getInvoices({
    String lang = 'en',
    int? page,
    int perPage = 10,
    String? invoiceReference,
    String? clientName,
    String? status,
    double? minValue,
    double? maxValue,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    try {
      final queryParams = <String, dynamic>{'lang': lang, 'per_page': perPage};

      if (page != null) {
        queryParams['page'] = page;
      }

      if (invoiceReference != null && invoiceReference.isNotEmpty) {
        queryParams['invoice_reference'] = invoiceReference;
      }

      if (clientName != null && clientName.isNotEmpty) {
        queryParams['client'] = clientName;
      }

      if (status != null && status.isNotEmpty) {
        queryParams['status'] = status.toLowerCase();
      }

      if (minValue != null) {
        queryParams['min_amount'] = minValue;
      }

      if (maxValue != null) {
        queryParams['max_amount'] = maxValue;
      }

      if (fromDate != null) {
        queryParams['from_date'] =
            '${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')}';
      }

      if (toDate != null) {
        queryParams['to_date'] =
            '${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')}';
      }

      final response = await _apiService.get(
        ApiConstants.invoices,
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

        return InvoicesListResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch invoices';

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
        requestOptions: RequestOptions(path: ApiConstants.invoices),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<InvoicesListResponseModel> getArchiveInvoices({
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
        ApiConstants.archiveInvoices,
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

        return InvoicesListResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch archived invoices';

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
        requestOptions: RequestOptions(path: ApiConstants.archiveInvoices),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}
