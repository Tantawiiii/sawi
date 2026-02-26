import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/product_model.dart';
import '../models/products_list_response_model.dart';
import '../repository/products_repository.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepository _repository;
  bool _hasCachedData = false;

  ProductsCubit({required ProductsRepository repository})
    : _repository = repository,
      super(ProductsInitial());

  Future<void> getProducts({
    String lang = 'en',
    int? page,
    int perPage = 10,
    String? serialNumber,
    String? barcode,
    String? name,
    String? category,
    bool forceRefresh = false,
  }) async {
    if (isClosed) return;

    final currentState = state;
    if (!_hasCachedData || forceRefresh) {
      emit(ProductsLoading());
    } else if (currentState is ProductsSuccess) {}
    try {
      final response = await _repository.getProducts(
        lang: lang,
        page: page,
        perPage: perPage,
        serialNumber: serialNumber,
        barcode: barcode,
        name: name,
        category: category,
      );

      if (isClosed) return;

      if (response.success) {
        _hasCachedData = true;
        emit(
          ProductsSuccess(
            products: response.data,
            pagination: response.pagination,
          ),
        );
      } else {
        if (!isClosed) {
          emit(ProductsError(message: response.message));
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
          emit(ProductsError(message: errorMessage));
        }
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        if (!isClosed) {
          emit(ProductsError(message: errorMessage));
        }
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      if (!isClosed) {
        emit(ProductsError(message: errorMessage));
      }
    }
  }
}
