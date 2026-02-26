import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/bank_model.dart';
import '../models/business_activity_model.dart';
import '../models/city_model.dart';
import '../models/company_size_model.dart';
import '../models/company_type_model.dart';
import '../models/register_response_model.dart';
import '../models/revenue_range_model.dart';
import '../repository/register_repository.dart';

export '../repository/register_repository.dart' show DocumentFile;

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterRepository _registerRepository;

  // Store loaded data to preserve it across state changes
  List<CompanyTypeModel>? _loadedCompanyTypes;
  List<CompanySizeModel>? _loadedCompanySizes;
  List<RevenueRangeModel>? _loadedRevenueRanges;
  List<BankModel>? _loadedBanks;
  List<BusinessActivityModel>? _loadedBusinessActivities;
  List<CityModel>? _loadedCities;

  RegisterCubit({required RegisterRepository registerRepository})
    : _registerRepository = registerRepository,
      super(RegisterInitial());

  /// Register a company
  Future<void> register({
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
    emit(RegisterLoading());
    try {
      final response = await _registerRepository.register(
        nameEn: nameEn,
        nameAr: nameAr,
        email: email,
        taxIdNumber: taxIdNumber,
        commercialRegistrationNumber: commercialRegistrationNumber,
        password: password,
        passwordConfirmation: passwordConfirmation,
        yearsInOperation: yearsInOperation,
        logo: logo,
        companyNationalAddress: companyNationalAddress,
        streetAddress1: streetAddress1,
        streetAddress2: streetAddress2,
        companyTypeId: companyTypeId,
        revenueRangeId: revenueRangeId,
        cityId: cityId,
        bankId: bankId,
        ibanNumber: ibanNumber,
        nationalIdNumber: nationalIdNumber,
        phoneNumber: phoneNumber,
        businessActivityId: businessActivityId,
        companySizeId: companySizeId,
        firstName: firstName,
        lastName: lastName,
        clientNameEn: clientNameEn,
        clientNameAr: clientNameAr,
        documents: documents,
        lang: lang,
      );

      if (response.success) {
        emit(RegisterSuccess(registerResponse: response));
      } else {
        emit(RegisterError(message: response.message));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      Map<String, List<String>>? validationErrors;

      // Extract validation errors from DioException if available
      if (e is DioException && e.response?.data is Map) {
        final data = e.response!.data as Map;
        if (data['_validation_errors'] is Map) {
          validationErrors = Map<String, List<String>>.from(
            data['_validation_errors'] as Map,
          );
        } else if (data['errors'] is Map) {
          // Fallback: extract directly from errors if _validation_errors not set
          validationErrors = <String, List<String>>{};
          final errors = data['errors'] as Map;
          errors.forEach((key, value) {
            if (value is List) {
              validationErrors![key.toString()] = value
                  .map((e) => e.toString())
                  .toList();
            } else if (value is String) {
              validationErrors![key.toString()] = [value];
            }
          });
        }
      }

      emit(RegisterError(message: errorMessage, fieldErrors: validationErrors));
    }
  }

  /// Fetch company types
  Future<void> fetchCompanyTypes({String lang = 'en', int? perPage}) async {
    emit(CompanyTypesLoading());
    try {
      final response = await _registerRepository.getCompanyTypes(
        lang: lang,
        perPage: perPage,
      );

      if (response.success) {
        _loadedCompanyTypes = response.data;
        emit(CompanyTypesLoaded(companyTypes: response.data));
      } else {
        emit(CompanyTypesError(message: response.message));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(CompanyTypesError(message: errorMessage));
    }
  }

  /// Fetch company sizes
  Future<void> fetchCompanySizes({String lang = 'en', int? perPage}) async {
    emit(CompanySizesLoading());
    try {
      final response = await _registerRepository.getCompanySizes(
        lang: lang,
        perPage: perPage,
      );

      if (response.success) {
        _loadedCompanySizes = response.data;
        emit(CompanySizesLoaded(companySizes: response.data));
      } else {
        emit(CompanySizesError(message: response.message));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(CompanySizesError(message: errorMessage));
    }
  }

  /// Fetch revenue ranges
  Future<void> fetchRevenueRanges({String lang = 'en', int? perPage}) async {
    emit(RevenueRangesLoading());
    try {
      final response = await _registerRepository.getRevenueRanges(
        lang: lang,
        perPage: perPage,
      );

      if (response.success) {
        _loadedRevenueRanges = response.data;
        emit(RevenueRangesLoaded(revenueRanges: response.data));
      } else {
        emit(RevenueRangesError(message: response.message));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(RevenueRangesError(message: errorMessage));
    }
  }

  /// Fetch cities
  Future<void> fetchCities({int? perPage}) async {
    emit(CitiesLoading());
    try {
      final response = await _registerRepository.getCities(perPage: perPage);

      if (response.success) {
        _loadedCities = response.data;
        emit(CitiesLoaded(cities: response.data));
      } else {
        emit(CitiesError(message: response.message));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(CitiesError(message: errorMessage));
    }
  }

  /// Fetch banks
  Future<void> fetchBanks() async {
    emit(BanksLoading());
    try {
      final response = await _registerRepository.getBanks();

      if (response.success) {
        _loadedBanks = response.data;
        emit(BanksLoaded(banks: response.data));
      } else {
        emit(BanksError(message: response.message));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(BanksError(message: errorMessage));
    }
  }

  /// Fetch business activities
  Future<void> fetchBusinessActivities({
    String lang = 'en',
    int? perPage,
  }) async {
    emit(BusinessActivitiesLoading());
    try {
      final response = await _registerRepository.getBusinessActivities(
        lang: lang,
        perPage: perPage,
      );

      if (response.success) {
        _loadedBusinessActivities = response.data;
        emit(BusinessActivitiesLoaded(businessActivities: response.data));
      } else {
        emit(BusinessActivitiesError(message: response.message));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(BusinessActivitiesError(message: errorMessage));
    }
  }

  // Getters to access loaded data
  List<CompanyTypeModel>? get loadedCompanyTypes => _loadedCompanyTypes;
  List<CompanySizeModel>? get loadedCompanySizes => _loadedCompanySizes;
  List<RevenueRangeModel>? get loadedRevenueRanges => _loadedRevenueRanges;
  List<BankModel>? get loadedBanks => _loadedBanks;
  List<BusinessActivityModel>? get loadedBusinessActivities =>
      _loadedBusinessActivities;
  List<CityModel>? get loadedCities => _loadedCities;
}
