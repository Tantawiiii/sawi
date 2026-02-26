import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/dio_error_utils.dart';
import 'package:sawi/features/home/company_profile/models/company_profile_model.dart';
import 'package:sawi/features/home/company_profile/repository/company_profile_repository.dart';

part 'general_settings_state.dart';

class GeneralSettingsCubit extends Cubit<GeneralSettingsState> {
  GeneralSettingsCubit({
    required CompanyProfileRepository companyProfileRepository,
    required String currentLang,
  })  : _repo = companyProfileRepository,
        _currentLang = currentLang,
        super(GeneralSettingsInitial());

  final CompanyProfileRepository _repo;
  final String _currentLang;

  Future<void> load() async {
    if (isClosed) return;
    emit(GeneralSettingsLoading());

    try {
      final profileResponse = await _repo.getCompanyProfile(lang: _currentLang);
      if (isClosed) return;
      if (!profileResponse.success) {
        emit(GeneralSettingsError(message: profileResponse.message));
        return;
      }

      final cities = await _repo.getCities(lang: _currentLang);
      if (isClosed) return;

      emit(GeneralSettingsLoaded(
        profile: profileResponse.data,
        cities: cities,
      ));
    } on DioException catch (e) {
      if (isClosed) return;
      emit(GeneralSettingsError(message: DioErrorUtils.getErrorMessage(e)));
    } catch (e) {
      if (isClosed) return;
      emit(GeneralSettingsError(message: e.toString()));
    }
  }

  Future<void> updateProfile({
    required String? nationalAddress,
    required String? streetAddress1,
    required String? streetAddress2,
    required int? cityId,
    File? logoFile,
  }) async {
    if (state is! GeneralSettingsLoaded) return;
    final current = state as GeneralSettingsLoaded;

    if (isClosed) return;
    emit(GeneralSettingsSaving());

    try {
      final address = <String, dynamic>{
        if (nationalAddress != null) 'national_address': nationalAddress,
        if (streetAddress1 != null) 'street_address_1': streetAddress1,
        if (streetAddress2 != null) 'street_address_2': streetAddress2,
        if (cityId != null) 'city_id': cityId,
      };

      final data = <String, dynamic>{
        if (address.isNotEmpty) 'address': address,
      };

      await _repo.updateCompanyProfile(
        data: data,
        logoFile: logoFile,
        lang: _currentLang,
      );

      if (isClosed) return;

      // Reload profile to get updated data (e.g. new logo URL)
      final profileResponse = await _repo.getCompanyProfile(lang: _currentLang);
      if (isClosed) return;
      if (profileResponse.success) {
        emit(GeneralSettingsUpdateSuccess(profile: profileResponse.data));
        emit(GeneralSettingsLoaded(
          profile: profileResponse.data,
          cities: current.cities,
        ));
      } else {
        emit(GeneralSettingsLoaded(
          profile: current.profile,
          cities: current.cities,
        ));
      }
    } on DioException catch (e) {
      if (isClosed) return;
      emit(GeneralSettingsError(message: DioErrorUtils.getErrorMessage(e)));
      emit(GeneralSettingsLoaded(
        profile: current.profile,
        cities: current.cities,
      ));
    } catch (e) {
      if (isClosed) return;
      emit(GeneralSettingsError(message: e.toString()));
      emit(GeneralSettingsLoaded(
        profile: current.profile,
        cities: current.cities,
      ));
    }
  }
}
