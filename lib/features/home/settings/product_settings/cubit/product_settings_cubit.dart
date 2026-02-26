import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/dio_error_utils.dart';
import '../models/product_settings_model.dart';
import '../repository/product_settings_repository.dart';

part 'product_settings_state.dart';

class ProductSettingsCubit extends Cubit<ProductSettingsState> {
  final ProductSettingsRepository _repository;

  ProductSettingsCubit({
    required ProductSettingsRepository repository,
  })  : _repository = repository,
        super(ProductSettingsInitial());

  Future<void> loadProductSettings({String lang = 'en'}) async {
    emit(ProductSettingsLoading());
    try {
      final settings = await _repository.getProductSettings(lang: lang);
      emit(ProductSettingsSuccess(settings: settings));
    } on DioException catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ProductSettingsError(message: errorMessage));
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ProductSettingsError(message: errorMessage));
    }
  }

  Future<void> updateProductSettings({
    String lang = 'en',
    bool? repeatedSerialNumber,
    bool? repeatedBarcode,
    List<String>? barcodeItems,
  }) async {
    emit(ProductSettingsLoading());
    try {
      final settings = await _repository.updateProductSettings(
        lang: lang,
        repeatedSerialNumber: repeatedSerialNumber,
        repeatedBarcode: repeatedBarcode,
        barcodeItems: barcodeItems,
      );
      emit(ProductSettingsSuccess(settings: settings));
    } on DioException catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ProductSettingsError(message: errorMessage));
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ProductSettingsError(message: errorMessage));
    }
  }
}


