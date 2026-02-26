import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/dio_error_utils.dart';
import '../../../../../core/services/storage_service.dart';
import '../models/invoice_settings_model.dart';
import '../repository/invoice_settings_repository.dart';

part 'invoice_settings_state.dart';

class InvoiceSettingsCubit extends Cubit<InvoiceSettingsState> {
  final InvoiceSettingsRepository _repository;
  final StorageService _storageService;

  InvoiceSettingsCubit({
    required InvoiceSettingsRepository repository,
    required StorageService storageService,
  })  : _repository = repository,
        _storageService = storageService,
        super(InvoiceSettingsInitial());

  Future<void> loadInvoiceSettings() async {
    emit(InvoiceSettingsLoading());
    try {
      final settings = await _repository.getInvoiceSettings();
      emit(InvoiceSettingsSuccess(settings: settings));
    } on DioException catch (e) {
      // If 404, create default settings
      if (e.response?.statusCode == 404) {
        await _createDefaultSettings();
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(InvoiceSettingsError(message: errorMessage));
      }
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(InvoiceSettingsError(message: errorMessage));
    }
  }

  Future<void> _createDefaultSettings() async {
    try {
      final user = _storageService.getUser();
      if (user == null) {
        emit(InvoiceSettingsError(
            message: 'User not found. Please login again.'));
        return;
      }

      final settings = await _repository.createInvoiceSettings(
        companyId: user.companyId,
        referenceCanChange: true,
        reference: 'INV',
        numberOfDays: 30,
      );
      emit(InvoiceSettingsSuccess(settings: settings));
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(InvoiceSettingsError(message: errorMessage));
    }
  }

  Future<void> updateInvoiceSettings({
    String lang = 'en',
    bool? referenceCanChange,
    String? reference,
    String? termsConditions,
    String? notes,
    int? numberOfDays,
  }) async {
    emit(InvoiceSettingsLoading());
    try {
      final settings = await _repository.updateInvoiceSettings(
        lang: lang,
        referenceCanChange: referenceCanChange,
        reference: reference,
        termsConditions: termsConditions,
        notes: notes,
        numberOfDays: numberOfDays,
      );
      emit(InvoiceSettingsSuccess(settings: settings));
    } on DioException catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(InvoiceSettingsError(message: errorMessage));
    } catch (e) {
      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(InvoiceSettingsError(message: errorMessage));
    }
  }
}

