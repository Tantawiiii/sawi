import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/product_details_model.dart';

class ProductDetailsRepository {
  final ApiService _apiService;

  ProductDetailsRepository({required ApiService apiService})
      : _apiService = apiService;

  Future<ProductDetailsModel> getProductDetails({
    required int productId,
    String? lang,
  }) async {
    try {
      final response = await _apiService.get(
        '${ApiConstants.products}/$productId',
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

        return ProductDetailsModel.fromJson(data);
      } else {
        String errorMessage = 'Failed to fetch product details';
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
        requestOptions: RequestOptions(path: '${ApiConstants.products}/$productId'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<ProductDetailsModel> updateProduct({
    required int productId,
    required String lang,
    required Map<String, dynamic> data,
  }) async {
    try {
      // If any field is a file, send multipart/form-data; otherwise JSON.
      final hasFile = data.values.any((value) => value is MultipartFile);
      final body = hasFile ? FormData.fromMap(data) : data;

      final response = await _apiService.post(
        '${ApiConstants.products}/$productId',
        queryParameters: {'lang': lang},
        data: body,
        options: hasFile
            ? Options(
                contentType: 'multipart/form-data',
                headers: {'Content-Type': 'multipart/form-data'},
              )
            : null,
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

        return ProductDetailsModel.fromJson(data);
      } else {
        String errorMessage = 'Failed to update product';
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
        requestOptions: RequestOptions(path: '${ApiConstants.products}/$productId'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  Future<void> deleteProduct({
    required int productId,
    required String lang,
  }) async {
    try {
      final response = await _apiService.delete(
        '${ApiConstants.products}/$productId',
        queryParameters: {'lang': lang},
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        String errorMessage = 'Failed to delete product';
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
        requestOptions: RequestOptions(path: '${ApiConstants.products}/$productId'),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

