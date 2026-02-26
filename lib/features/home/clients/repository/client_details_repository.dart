import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/client_details_model.dart';

class ClientDetailsRepository {
  final ApiService _apiService;

  ClientDetailsRepository({required ApiService apiService})
      : _apiService = apiService;

  Future<ClientDetailsModel> getClientDetails(int clientId, {String? lang}) async {
    try {
      final response = await _apiService.get(
        '${ApiConstants.clients}/$clientId',
        queryParameters: lang != null ? {'lang': lang} : null,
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

        final data = responseData['data'] as Map<String, dynamic>?;
        if (data == null) {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'No data in response',
          );
        }

        return ClientDetailsModel.fromJson(data);
      } else {
        String errorMessage = 'Failed to fetch client details';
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
        requestOptions: RequestOptions(path: '${ApiConstants.clients}/$clientId'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<ClientDetailsModel> updateClient({
    required int clientId,
    required String lang,
    required dynamic data,
  }) async {
    try {
      final options = data is FormData
          ? Options(
              contentType: 'multipart/form-data',
              headers: {'Content-Type': 'multipart/form-data'},
            )
          : null;

      final response = await _apiService.post(
        '${ApiConstants.clients}/$clientId',
        queryParameters: {'lang': lang},
        data: data,
        options: options,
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

        final data = responseData['data'] as Map<String, dynamic>?;
        if (data == null) {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'No data in response',
          );
        }

        return ClientDetailsModel.fromJson(data);
      } else {
        String errorMessage = 'Failed to update client';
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
        requestOptions: RequestOptions(path: '${ApiConstants.clients}/$clientId'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> deleteClient({
    required int clientId,
    required String lang,
  }) async {
    try {
      final response = await _apiService.delete(
        '${ApiConstants.clients}/$clientId',
        queryParameters: {'lang': lang},
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        String errorMessage = 'Failed to delete client';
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
        requestOptions: RequestOptions(path: '${ApiConstants.clients}/$clientId'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

