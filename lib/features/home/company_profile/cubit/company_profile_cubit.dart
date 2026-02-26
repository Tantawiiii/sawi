import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/company_profile_model.dart';
import '../repository/company_profile_repository.dart';

part 'company_profile_state.dart';

class CompanyProfileCubit extends Cubit<CompanyProfileState> {
  final CompanyProfileRepository _repository;

  CompanyProfileCubit({required CompanyProfileRepository repository})
      : _repository = repository,
        super(CompanyProfileInitial());

  Future<void> getCompanyProfile({String lang = 'en'}) async {
    if (isClosed) return;

    emit(CompanyProfileLoading());

    try {
      final response = await _repository.getCompanyProfile(lang: lang);

      if (isClosed) return;

      if (response.success) {
        emit(CompanyProfileSuccess(profile: response.data));
      } else {
        if (!isClosed) {
          emit(CompanyProfileError(message: response.message));
        }
      }
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        if (!isClosed) {
          emit(CompanyProfileError(message: errorMessage));
        }
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        if (!isClosed) {
          emit(CompanyProfileError(message: errorMessage));
        }
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed) {
        emit(CompanyProfileError(message: errorMessage));
      }
    }
  }
}

