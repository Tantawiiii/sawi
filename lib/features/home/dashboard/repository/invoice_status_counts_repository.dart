import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/invoice_status_counts_response_model.dart';

class InvoiceStatusCountsRepository {
  final ApiService _apiService;

  InvoiceStatusCountsRepository({required ApiService apiService})
      : _apiService = apiService;

  Future<InvoiceStatusCountsResponseModel> getInvoiceStatusCounts(
      {String lang = 'en'}) async {
    try {
      final response = await _apiService.get(
        ApiConstants.invoiceStatusCounts,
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

        return InvoiceStatusCountsResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch invoice status counts';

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
        requestOptions: RequestOptions(path: ApiConstants.invoiceStatusCounts),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

