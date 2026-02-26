import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/bank_model.dart';
import '../models/business_activity_model.dart';
import '../models/city_model.dart';
import '../models/company_size_model.dart';
import '../models/company_type_model.dart';
import '../models/register_response_model.dart';
import '../models/revenue_range_model.dart';

class RegisterRepository {
  final ApiService _apiService;

  RegisterRepository({
    required ApiService apiService,
  }) : _apiService = apiService;

  /// Register a company
  Future<RegisterResponseModel> register({
    required String nameEn,
    required String nameAr,
    required String email,
    required String taxIdNumber,
    required String commercialRegistrationNumber,
    required String password,
    required String passwordConfirmation,
    required int yearsInOperation,
    File? logo,
    required int companyNationalAddress,
    required String streetAddress1,
    String? streetAddress2,
    required int companyTypeId,
    required int revenueRangeId,
    required int cityId,
    required int bankId,
    required String ibanNumber,
    required String nationalIdNumber,
    required String phoneNumber,
    required int businessActivityId,
    required int companySizeId,
    required String firstName,
    required String lastName,
    required String clientNameEn,
    required String clientNameAr,
    List<DocumentFile>? documents,
    String lang = 'en',
  }) async {
    try {
      final formData = FormData();

      // Add text fields
      formData.fields.addAll([
        MapEntry('name_en', nameEn),
        MapEntry('name_ar', nameAr),
        MapEntry('email', email),
        MapEntry('tax_id_number', taxIdNumber),
        MapEntry('commercial_registration_number', commercialRegistrationNumber),
        MapEntry('password', password),
        MapEntry('password_confirmation', passwordConfirmation),
        MapEntry('years_in_operation', yearsInOperation.toString()),
        MapEntry('company_national_address', companyNationalAddress.toString()),
        MapEntry('street_address_1', streetAddress1),
        if (streetAddress2 != null) MapEntry('street_address_2', streetAddress2),
        MapEntry('company_type_id', companyTypeId.toString()),
        MapEntry('revenue_range_id', revenueRangeId.toString()),
        MapEntry('city_id', cityId.toString()),
        MapEntry('bank_id', bankId.toString()),
        MapEntry('iban_number', ibanNumber),
        MapEntry('national_id_number', nationalIdNumber),
        MapEntry('phone_number', phoneNumber),
        MapEntry('business_activity_id', businessActivityId.toString()),
        MapEntry('company_size_id', companySizeId.toString()),
        MapEntry('first_name', firstName),
        MapEntry('last_name', lastName),
        MapEntry('client_name_en', clientNameEn),
        MapEntry('client_name_ar', clientNameAr),
      ]);

      // Add logo file if provided
      if (logo != null) {
        formData.files.add(
          MapEntry(
            'logo',
            await MultipartFile.fromFile(
              logo.path,
              filename: logo.path.split('/').last,
            ),
          ),
        );
      }

      // Add documents
      if (documents != null && documents.isNotEmpty) {
        for (int i = 0; i < documents.length; i++) {
          final doc = documents[i];
          if (doc.file != null) {
            formData.files.add(
              MapEntry(
                'documents[$i][file_path]',
                await MultipartFile.fromFile(
                  doc.file!.path,
                  filename: doc.file!.path.split('/').last,
                ),
              ),
            );
            formData.fields.add(
              MapEntry('documents[$i][document_type]', doc.documentType),
            );
          }
        }
      }

      final response = await _apiService.post(
        ApiConstants.register,
        queryParameters: {'lang': lang},
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          headers: {
            'Content-Type': 'multipart/form-data',
          },
        ),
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

        return RegisterResponseModel.fromJson(responseData);
      } else {
        String errorMessage = 'Registration failed';
        Map<String, List<String>>? validationErrors;
        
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
            } else if (errorData['errors'] is Map) {
              final errors = errorData['errors'] as Map;
              final firstError = errors.values.first;
              if (firstError is List && firstError.isNotEmpty) {
                errorMessage = firstError.first.toString();
              } else if (firstError is String) {
                errorMessage = firstError;
              }
            }

            // Extract validation errors map
            if (errorData['errors'] is Map) {
              validationErrors = <String, List<String>>{};
              final errors = errorData['errors'] as Map;
              errors.forEach((key, value) {
                if (value is List) {
                  validationErrors![key.toString()] = 
                      value.map((e) => e.toString()).toList();
                } else if (value is String) {
                  validationErrors![key.toString()] = [value];
                }
              });
            }
          } catch (e) {
            if (e is DioException) rethrow;
          }
        }

        // Attach validation errors to response data for extraction in cubit
        final errorResponse = response;
        if (validationErrors != null && errorResponse.data is Map) {
          (errorResponse.data as Map)['_validation_errors'] = validationErrors;
        }

        throw DioException(
          requestOptions: response.requestOptions,
          response: errorResponse,
          type: DioExceptionType.badResponse,
          error: errorMessage,
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.register),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  /// Fetch company types
  Future<CompanyTypesResponseModel> getCompanyTypes({
    String lang = 'en',
    int? perPage,
  }) async {
    try {
      final queryParams = <String, dynamic>{'lang': lang};
      if (perPage != null) {
        queryParams['per_page'] = perPage;
      }

      final response = await _apiService.get(
        ApiConstants.companyTypes,
        queryParameters: queryParams,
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

        return CompanyTypesResponseModel.fromJson(responseData);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch company types',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.companyTypes),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  /// Fetch company sizes
  Future<CompanySizesResponseModel> getCompanySizes({
    String lang = 'en',
    int? perPage,
  }) async {
    try {
      final queryParams = <String, dynamic>{'lang': lang};
      if (perPage != null) {
        queryParams['per_page'] = perPage;
      }

      final response = await _apiService.get(
        ApiConstants.companySizes,
        queryParameters: queryParams,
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

        return CompanySizesResponseModel.fromJson(responseData);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch company sizes',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.companySizes),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  /// Fetch revenue ranges
  Future<RevenueRangesResponseModel> getRevenueRanges({
    String lang = 'en',
    int? perPage,
  }) async {
    try {
      final queryParams = <String, dynamic>{'lang': lang};
      if (perPage != null) {
        queryParams['per_page'] = perPage;
      }

      final response = await _apiService.get(
        ApiConstants.revenueRanges,
        queryParameters: queryParams,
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

        return RevenueRangesResponseModel.fromJson(responseData);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch revenue ranges',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.revenueRanges),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  /// Fetch cities
  Future<CitiesResponseModel> getCities({
    int? perPage,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (perPage != null) {
        queryParams['per_page'] = perPage;
      }

      final response = await _apiService.get(
        ApiConstants.cities,
        queryParameters: queryParams,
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

        return CitiesResponseModel.fromJson(responseData);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch cities',
        );
      }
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

  /// Fetch banks
  Future<BanksResponseModel> getBanks() async {
    try {
      final response = await _apiService.get(
        ApiConstants.banks,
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

        return BanksResponseModel.fromJson(responseData);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch banks',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.banks),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }

  /// Fetch business activities
  Future<BusinessActivitiesResponseModel> getBusinessActivities({
    String lang = 'en',
    int? perPage,
  }) async {
    try {
      final queryParams = <String, dynamic>{'lang': lang};
      if (perPage != null) {
        queryParams['per_page'] = perPage;
      }

      final response = await _apiService.get(
        ApiConstants.businessActivities,
        queryParameters: queryParams,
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

        return BusinessActivitiesResponseModel.fromJson(responseData);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch business activities',
        );
      }
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: ApiConstants.businessActivities),
        type: DioExceptionType.unknown,
        error: e.toString(),
      );
    }
  }
}

/// Helper class for document files
class DocumentFile {
  final File? file;
  final String documentType;

  DocumentFile({
    this.file,
    required this.documentType,
  });
}

