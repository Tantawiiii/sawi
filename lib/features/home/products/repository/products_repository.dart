import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/products_list_response_model.dart';
import '../models/product_model.dart';

class ProductsRepository {
  final ApiService _apiService;

  ProductsRepository({required ApiService apiService})
    : _apiService = apiService;

  Future<ProductsListResponseModel> getProducts({
    String lang = 'en',
    int? page,
    int perPage = 10,
    int? isActive,
    String? serialNumber,
    String? barcode,
    String? name,
    String? category,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'lang': lang,
        if (page != null) 'page': page,
        'per_page': perPage,
        if (isActive != null) 'is_active': isActive,
        if (serialNumber != null && serialNumber.isNotEmpty)
          'serial_number': serialNumber,
        if (barcode != null && barcode.isNotEmpty) 'barcode': barcode,
        if (name != null && name.isNotEmpty) 'name': name,
        if (category != null && category.isNotEmpty) 'category': category,
      };

      final response = await _apiService.get(
        ApiConstants.products,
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

        return ProductsListResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch products';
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
        requestOptions: RequestOptions(path: ApiConstants.products),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<ProductModel> createProduct({
    String lang = 'en',
    required String nameEn,
    required String nameAr,
    required String descriptionEn,
    required String descriptionAr,
    required int unitMeasureId,
    required int taxSettingId,
    required String unitPrice,
    int? productTypeId,
    bool isActive = true,
    required String serialNumber,
    required String barcodeText,
    required dynamic barcodeImage,
  }) async {
    try {
      final bodyMap = <String, dynamic>{
        'name_en': nameEn,
        'name_ar': nameAr,
        'description_en': descriptionEn,
        'description_ar': descriptionAr,
        'unit_measure_id': unitMeasureId,
        'tax_setting_id': taxSettingId,
        'unit_price': unitPrice,
        if (productTypeId != null) 'product_type_id': productTypeId,
        'is_active': isActive ? 1 : 0,
        'serial_number': serialNumber,
        'barcode_text': barcodeText,
        'barcode_image': barcodeImage,
      };

      final hasFile = bodyMap.values.any((value) => value is MultipartFile);
      final data = hasFile ? FormData.fromMap(bodyMap) : bodyMap;

      final response = await _apiService.post(
        ApiConstants.products,
        queryParameters: {'lang': lang},
        data: data,
        options: hasFile
            ? Options(
                contentType: 'multipart/form-data',
                headers: {'Content-Type': 'multipart/form-data'},
              )
            : null,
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

        return ProductModel.fromJson(data);
      } else {
        String errorMessage = 'Failed to create product';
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
            // keep default message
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
        requestOptions: RequestOptions(path: ApiConstants.products),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}
