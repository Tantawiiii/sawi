import 'package:dio/dio.dart';

import '../../../../../core/network/api_service.dart';
import '../../../../../core/services/storage_service.dart';
import '../models/invoice_settings_model.dart';

class InvoiceSettingsRepository {
  final ApiService _apiService;
  final StorageService _storageService;

  InvoiceSettingsRepository({
    required ApiService apiService,
    required StorageService storageService,
  })  : _apiService = apiService,
        _storageService = storageService;

  Future<InvoiceSettingsModel> getInvoiceSettings() async {
    try {
      final response = await _apiService.get(
        '/invoice-settings',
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

        final data = responseData['data'] as Map<String, dynamic>?;
        if (data == null) {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'No data in response',
          );
        }

        return InvoiceSettingsModel.fromJson(data);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch invoice settings',
        );
      }
    } on DioException catch (e) {
      // If 404, settings don't exist - return null to create new
      if (e.response?.statusCode == 404) {
        rethrow;
      }
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '/invoice-settings'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<InvoiceSettingsModel> createInvoiceSettings({
    required int companyId,
    bool? referenceCanChange,
    String? reference,
    String? termsConditions,
    String? notes,
    int? numberOfDays,
  }) async {
    try {
      final body = <String, dynamic>{
        'company_id': companyId,
      };

      if (referenceCanChange != null) {
        body['reference_can_change'] = referenceCanChange ? 1 : 0;
      }
      if (reference != null) {
        body['reference'] = reference;
      }
      if (termsConditions != null) {
        body['terms_conditions'] = termsConditions;
      }
      if (notes != null) {
        body['notes'] = notes;
      }
      if (numberOfDays != null) {
        body['number_of_days'] = numberOfDays;
      }

      final response = await _apiService.post(
        '/invoice-settings',
        data: body,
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

        final data = responseData['data'] as Map<String, dynamic>?;
        if (data == null) {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'No data in response',
          );
        }

        return InvoiceSettingsModel.fromJson(data);
      } else {
        String errorMessage = 'Failed to create invoice settings';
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
        requestOptions: RequestOptions(path: '/invoice-settings'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<InvoiceSettingsModel> updateInvoiceSettings({
    String lang = 'en',
    bool? referenceCanChange,
    String? reference,
    String? termsConditions,
    String? notes,
    int? numberOfDays,
  }) async {
    try {
      final body = <String, dynamic>{};

      if (referenceCanChange != null) {
        body['reference_can_change'] = referenceCanChange ? 1 : 0;
      }
      if (reference != null) {
        body['reference'] = reference;
      }
      if (termsConditions != null) {
        body['terms_conditions'] = termsConditions;
      }
      if (notes != null) {
        body['notes'] = notes;
      }
      if (numberOfDays != null) {
        body['number_of_days'] = numberOfDays;
      }

      final response = await _apiService.put(
        '/invoice-settings',
        queryParameters: {'lang': lang},
        data: body,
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

        return InvoiceSettingsModel.fromJson(data);
      } else {
        String errorMessage = 'Failed to update invoice settings';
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
        requestOptions: RequestOptions(path: '/invoice-settings'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

