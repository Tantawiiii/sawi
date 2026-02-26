import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/clients_list_response_model.dart';

class ClientsRepository {
  final ApiService _apiService;

  ClientsRepository({required ApiService apiService})
      : _apiService = apiService;

  Future<ClientsListResponseModel> getClients({
    String lang = 'ar',
    int? page,
    int perPage = 10,
    String? email,
    String? companyName,
    String? clientUniqueNumber,
    String? phone,
    String? taxNumber,
    String? clientName,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'lang': lang,
        if (page != null) 'page': page,
        'per_page': perPage,
        if (email != null && email.isNotEmpty) 'email': email,
        if (companyName != null && companyName.isNotEmpty)
          'company_name': companyName,
        if (clientUniqueNumber != null && clientUniqueNumber.isNotEmpty)
          'client_unique_number': clientUniqueNumber,
        if (phone != null && phone.isNotEmpty) 'phone': phone,
        if (taxNumber != null && taxNumber.isNotEmpty) 'tax_number': taxNumber,
        if (clientName != null && clientName.isNotEmpty)
          'client_name': clientName,
      };

      final response = await _apiService.get(
        ApiConstants.clients,
        queryParameters: queryParams,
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

        return ClientsListResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch clients';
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
        requestOptions: RequestOptions(path: ApiConstants.clients),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<Map<String, dynamic>> createClient({
    required String lang,
    required dynamic data, // Can be FormData or Map
  }) async {
    try {
      final Options? options;
      if (data is FormData) {
        options = Options(
          contentType: 'multipart/form-data',
          headers: {
            'Content-Type': 'multipart/form-data',
          },
        );
      } else {
        options = null;
      }

      final response = await _apiService.post(
        ApiConstants.clients,
        queryParameters: {'lang': lang},
        data: data,
        options: options,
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

        return responseData;
      } else {
        String errorMessage = 'Failed to create client';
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
        requestOptions: RequestOptions(path: ApiConstants.clients),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

