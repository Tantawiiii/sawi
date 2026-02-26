import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/invoice_details_model.dart';

class InvoiceDetailsRepository {
  final ApiService _apiService;

  InvoiceDetailsRepository({required ApiService apiService})
    : _apiService = apiService;

  Future<InvoiceDetailsModel> getInvoiceDetails(int invoiceId) async {
    try {
      final response = await _apiService.get(
        '${ApiConstants.invoices}/$invoiceId',
      );

      // Handle successful response (200)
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

        // Extract data from response
        final data = responseData['data'] as Map<String, dynamic>?;
        if (data == null) {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'No data in response',
          );
        }

        return InvoiceDetailsModel.fromJson(data);
      } else {
        String errorMessage = 'Failed to fetch invoice details';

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
          path: '${ApiConstants.invoices}/$invoiceId',
        ),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> updateInvoice({
    required int invoiceId,
    required Map<String, dynamic> data,
  }) async {
    try {
      final response = await _apiService.put(
        '${ApiConstants.invoices}/$invoiceId',
        data: data,
      );

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        return;
      }

      String errorMessage = 'Failed to update invoice';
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
        } catch (e) {}
      }

      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: errorMessage,
      );
    } on DioException {
      rethrow;
    } catch (e) {
      if (e is DioException) rethrow;
      throw DioException(
        requestOptions: RequestOptions(
          path: '${ApiConstants.invoices}/$invoiceId',
        ),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> deleteInvoice({required int invoiceId}) async {
    try {
      await _apiService.delete('${ApiConstants.invoices}/$invoiceId');
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(
          path: '${ApiConstants.invoices}/$invoiceId',
        ),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}
