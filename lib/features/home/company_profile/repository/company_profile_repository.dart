import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/company_profile_model.dart';

/// City item from GET /cities (id, name_en, name_ar).
class CityItem {
  final int id;
  final String nameEn;
  final String nameAr;

  CityItem({required this.id, required this.nameEn, required this.nameAr});

  String get name => nameEn.isNotEmpty ? nameEn : nameAr;
}

class CompanyProfileRepository {
  final ApiService _apiService;

  CompanyProfileRepository({required ApiService apiService})
      : _apiService = apiService;

  Future<CompanyProfileResponseModel> getCompanyProfile({
    String lang = 'en',
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.companyProfile,
        queryParameters: {'lang': lang},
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

        return CompanyProfileResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Failed to fetch company profile';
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
        requestOptions: RequestOptions(path: ApiConstants.companyProfile),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  /// Fetches cities from GET /cities (e.g. for address city dropdown).
  Future<List<CityItem>> getCities({String? lang}) async {
    try {
      final response = await _apiService.get(
        ApiConstants.cities,
        queryParameters: lang != null ? {'lang': lang} : null,
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final list = data is Map
            ? (data['data'] as List<dynamic>?)
            : response.data as List<dynamic>?;
        if (list == null) return [];
        return list.map((item) {
          final map = item is Map<String, dynamic>
              ? item
              : Map<String, dynamic>.from(item as Map);
          return CityItem(
            id: (map['id'] as num?)?.toInt() ?? 0,
            nameEn: map['name_en'] as String? ?? map['name'] as String? ?? '',
            nameAr: map['name_ar'] as String? ?? '',
          );
        }).toList();
      }
      return [];
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.cities),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  /// Updates company profile. POST update-company-profile?lang=...
  /// [data] should contain editable fields (e.g. address: { national_address, street_address_1, street_address_2, city_id }).
  /// If [logoFile] is provided, request is sent as multipart with logo file.
  Future<void> updateCompanyProfile({
    required Map<String, dynamic> data,
    File? logoFile,
    String? lang,
  }) async {
    try {
      final queryParams = lang != null ? {'lang': lang} : null;

      if (logoFile != null && await logoFile.exists()) {
        final map = <String, dynamic>{
          'logo': await MultipartFile.fromFile(
            logoFile.path,
            filename: logoFile.path.split(RegExp(r'[/\\]')).last,
          ),
        };
        for (final e in data.entries) {
          if (e.key == 'address' && e.value is Map) {
            map['address'] = jsonEncode(e.value);
          } else if (e.value != null) {
            map[e.key] = e.value;
          }
        }
        final formData = FormData.fromMap(map);
        final response = await _apiService.post(
          ApiConstants.updateCompanyProfile,
          data: formData,
          queryParameters: queryParams,
        );
        if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
          return;
        }
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: (response.data is Map && response.data['message'] != null)
              ? response.data['message'] as String
              : 'Failed to update company profile',
        );
      }

      final response = await _apiService.post(
        ApiConstants.updateCompanyProfile,
        data: data,
        queryParameters: queryParams,
      );

      if (response.statusCode != null && response.statusCode! >= 200 && response.statusCode! < 300) {
        return;
      }

      String errorMessage = 'Failed to update company profile';
      if (response.data is Map && response.data['message'] != null) {
        errorMessage = response.data['message'] as String;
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
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.updateCompanyProfile),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

