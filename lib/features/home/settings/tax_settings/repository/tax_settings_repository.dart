import 'package:dio/dio.dart';

import '../../../../../core/network/api_constants.dart';
import '../../../../../core/network/api_service.dart';
import '../models/tax_settings_model.dart';

class TaxSettingsRepository {
  final ApiService _apiService;

  TaxSettingsRepository({
    required ApiService apiService,
  }) : _apiService = apiService;

  Future<(List<TaxSetting>, TaxSettingsPagination?)> getTaxSettings({
    String lang = 'en',
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.taxSettings,
        queryParameters: {
          'lang': lang,
          'page': page,
          'per_page': perPage,
          'is_active': 1,
        },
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

        final items = (responseData['data'] as List<dynamic>? ?? [])
            .map((e) => TaxSetting.fromJson(
                  e as Map<String, dynamic>,
                ))
            .toList();

        TaxSettingsPagination? pagination;
        final paginationJson =
            responseData['pagination'] as Map<String, dynamic>?;
        if (paginationJson != null) {
          pagination = TaxSettingsPagination.fromJson(paginationJson);
        }

        return (items, pagination);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch tax settings',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.taxSettings),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<TaxSetting> createTaxSetting({
    String lang = 'en',
    required String nameEn,
    required String nameAr,
    required double percentage,
    bool isActive = true,
  }) async {
    try {
      final body = <String, dynamic>{
        'name_en': nameEn,
        'name_ar': nameAr,
        'percentage': percentage,
        'is_active': isActive ? 1 : 0,
      };

      final response = await _apiService.post(
        ApiConstants.taxSettings,
        queryParameters: {'lang': lang},
        data: body,
      );

      if ((response.statusCode == 200 || response.statusCode == 201) &&
          response.data != null) {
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

        return TaxSetting.fromJson(data);
      } else {
        String errorMessage = 'Failed to create tax setting';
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
          } catch (_) {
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
        requestOptions: RequestOptions(path: ApiConstants.taxSettings),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<TaxSetting> updateTaxSetting({
    String lang = 'en',
    required int id,
    String? nameEn,
    String? nameAr,
    double? percentage,
    bool? isActive,
  }) async {
    try {
      final body = <String, dynamic>{};

      if (nameEn != null) {
        body['name_en'] = nameEn;
      }
      if (nameAr != null) {
        body['name_ar'] = nameAr;
      }
      if (percentage != null) {
        body['percentage'] = percentage;
      }
      if (isActive != null) {
        body['is_active'] = isActive ? 1 : 0;
      }

      final response = await _apiService.put(
        '${ApiConstants.taxSettings}/$id',
        queryParameters: {'lang': lang},
        data: body,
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

        return TaxSetting.fromJson(data);
      } else {
        String errorMessage = 'Failed to update tax setting';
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
          } catch (_) {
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
            RequestOptions(path: '${ApiConstants.taxSettings}/$id'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> deleteTaxSetting({
    String lang = 'en',
    required int id,
  }) async {
    try {
      final response = await _apiService.delete(
        '${ApiConstants.taxSettings}/$id',
        queryParameters: {'lang': lang},
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to delete tax setting',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions:
            RequestOptions(path: '${ApiConstants.taxSettings}/$id'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}


