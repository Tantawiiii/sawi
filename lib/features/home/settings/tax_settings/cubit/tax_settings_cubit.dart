import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/dio_error_utils.dart';
import '../models/tax_settings_model.dart';
import '../repository/tax_settings_repository.dart';

part 'tax_settings_state.dart';

class TaxSettingsCubit extends Cubit<TaxSettingsState> {
  final TaxSettingsRepository _repository;

  TaxSettingsCubit({
    required TaxSettingsRepository repository,
  })  : _repository = repository,
        super(TaxSettingsInitial());

  Future<void> loadTaxSettings({
    String lang = 'en',
    int page = 1,
    int perPage = 5,
  }) async {
    emit(TaxSettingsLoading());
    try {
      final (items, pagination) = await _repository.getTaxSettings(
        lang: lang,
        page: page,
        perPage: perPage,
      );
      emit(
        TaxSettingsSuccess(
          taxes: items,
          pagination: pagination,
          currentPage: page,
          perPage: perPage,
        ),
      );
    } on DioException catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(TaxSettingsError(message: errorMessage));
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(TaxSettingsError(message: errorMessage));
    }
  }

  Future<void> createTaxSetting({
    String lang = 'en',
    required String nameEn,
    required String nameAr,
    required double percentage,
    bool isActive = true,
    int perPage = 5,
  }) async {
    emit(TaxSettingsLoading());
    try {
      await _repository.createTaxSetting(
        lang: lang,
        nameEn: nameEn,
        nameAr: nameAr,
        percentage: percentage,
        isActive: isActive,
      );
      await loadTaxSettings(lang: lang, page: 1, perPage: perPage);
    } on DioException catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(TaxSettingsError(message: errorMessage));
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(TaxSettingsError(message: errorMessage));
    }
  }

  Future<void> updateTaxSetting({
    String lang = 'en',
    required int id,
    String? nameEn,
    String? nameAr,
    double? percentage,
    bool? isActive,
    int page = 1,
    int perPage = 5,
  }) async {
    emit(TaxSettingsLoading());
    try {
      await _repository.updateTaxSetting(
        lang: lang,
        id: id,
        nameEn: nameEn,
        nameAr: nameAr,
        percentage: percentage,
        isActive: isActive,
      );
      await loadTaxSettings(lang: lang, page: page, perPage: perPage);
    } on DioException catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(TaxSettingsError(message: errorMessage));
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(TaxSettingsError(message: errorMessage));
    }
  }

  Future<void> deleteTaxSetting({
    String lang = 'en',
    required int id,
    int page = 1,
    int perPage = 5,
  }) async {
    emit(TaxSettingsLoading());
    try {
      await _repository.deleteTaxSetting(
        lang: lang,
        id: id,
      );
      await loadTaxSettings(lang: lang, page: page, perPage: perPage);
    } on DioException catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(TaxSettingsError(message: errorMessage));
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(TaxSettingsError(message: errorMessage));
    }
  }
}


