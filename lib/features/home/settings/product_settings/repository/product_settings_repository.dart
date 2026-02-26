import 'package:dio/dio.dart';

import '../../../../../core/network/api_constants.dart';
import '../../../../../core/network/api_service.dart';
import '../models/product_settings_model.dart';
import '../models/product_type_model.dart';
import '../models/unit_measure_model.dart';

class ProductSettingsRepository {
  final ApiService _apiService;

  ProductSettingsRepository({
    required ApiService apiService,
  }) : _apiService = apiService;

  Future<ProductSettingsModel> getProductSettings({String lang = 'en'}) async {
    try {
      final response = await _apiService.get(
        ApiConstants.productSettings,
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

        final data = responseData['data'] as Map<String, dynamic>?;
        if (data == null) {
          throw DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'No data in response',
          );
        }

        return ProductSettingsModel.fromJson(data);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch product settings',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.productSettings),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<ProductSettingsModel> updateProductSettings({
    String lang = 'en',
    bool? repeatedSerialNumber,
    bool? repeatedBarcode,
    List<String>? barcodeItems,
  }) async {
    try {
      final body = <String, dynamic>{};

      if (repeatedSerialNumber != null) {
        body['repeated_serial_number'] = repeatedSerialNumber ? 1 : 0;
      }
      if (repeatedBarcode != null) {
        body['repeated_barcode'] = repeatedBarcode ? 1 : 0;
      }
      if (barcodeItems != null) {
        body['barcode_items'] = barcodeItems;
      }

      final response = await _apiService.put(
        ApiConstants.productSettings,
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

        return ProductSettingsModel.fromJson(data);
      } else {
        String errorMessage = 'Failed to update product settings';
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
        requestOptions: RequestOptions(path: ApiConstants.productSettings),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<List<ProductTypeModel>> getProductTypes({String lang = 'en'}) async {
    try {
      final response = await _apiService.get(
        ApiConstants.productTypes,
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

        final data = responseData['data'] as List<dynamic>?;
        if (data == null) {
          return <ProductTypeModel>[];
        }

        return data
            .map((e) => ProductTypeModel.fromJson(
                  e as Map<String, dynamic>,
                ))
            .toList();
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch product types',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.productTypes),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<ProductTypeModel> createProductType({
    String lang = 'en',
    required String nameEn,
    required String nameAr,
    required bool isActive,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.productTypes,
        queryParameters: {'lang': lang},
        data: {
          'name_en': nameEn,
          'name_ar': nameAr,
          'is_active': isActive,
        },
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

        return ProductTypeModel.fromJson(data);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to create product type',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.productTypes),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<ProductTypeModel> updateProductType({
    required int id,
    String lang = 'en',
    String? nameEn,
    String? nameAr,
    bool? isActive,
  }) async {
    try {
      final body = <String, dynamic>{};
      if (nameEn != null) body['name_en'] = nameEn;
      if (nameAr != null) body['name_ar'] = nameAr;
      if (isActive != null) body['is_active'] = isActive;

      final response = await _apiService.put(
        '${ApiConstants.productTypes}/$id',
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

        return ProductTypeModel.fromJson(data);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to update product type',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '${ApiConstants.productTypes}/$id'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> deleteProductType({
    required int id,
    String lang = 'en',
  }) async {
    try {
      final response = await _apiService.delete(
        '${ApiConstants.productTypes}/$id',
        queryParameters: {'lang': lang},
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to delete product type',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '${ApiConstants.productTypes}/$id'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<List<UnitMeasureModel>> getUnitMeasures({
    String lang = 'en',
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.unitMeasures,
        queryParameters: {
          'lang': lang,
          'page': page,
          'per_page': perPage,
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

        final data = responseData['data'] as List<dynamic>?;
        if (data == null) {
          return <UnitMeasureModel>[];
        }

        return data
            .map(
              (e) => UnitMeasureModel.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList();
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch unit measures',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.unitMeasures),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<UnitMeasureModel> createUnitMeasure({
    String lang = 'en',
    required String nameEn,
    required String nameAr,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.unitMeasures,
        queryParameters: {'lang': lang},
        data: {
          'name_en': nameEn,
          'name_ar': nameAr,
        },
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

        return UnitMeasureModel.fromJson(data);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to create unit measure',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.unitMeasures),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<UnitMeasureModel> updateUnitMeasure({
    required int id,
    String lang = 'en',
    String? nameEn,
    String? nameAr,
  }) async {
    try {
      final body = <String, dynamic>{};
      if (nameEn != null) body['name_en'] = nameEn;
      if (nameAr != null) body['name_ar'] = nameAr;

      final response = await _apiService.put(
        '${ApiConstants.unitMeasures}/$id',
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

        return UnitMeasureModel.fromJson(data);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to update unit measure',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions:
            RequestOptions(path: '${ApiConstants.unitMeasures}/$id'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> deleteUnitMeasure({
    required int id,
    String lang = 'en',
  }) async {
    try {
      final response = await _apiService.delete(
        '${ApiConstants.unitMeasures}/$id',
        queryParameters: {'lang': lang},
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to delete unit measure',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions:
            RequestOptions(path: '${ApiConstants.unitMeasures}/$id'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

