import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/product_details_model.dart';
import '../repository/product_details_repository.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final ProductDetailsRepository _repository;
  ProductDetailsModel? _lastProduct;

  ProductDetailsCubit({required ProductDetailsRepository repository})
      : _repository = repository,
        super(ProductDetailsInitial());

  ProductDetailsModel? get lastProduct => _lastProduct;

  Future<void> getProductDetails({
    required int productId,
    String lang = 'en',
  }) async {
    if (isClosed) return;

    emit(ProductDetailsLoading());
    try {
      final product = await _repository.getProductDetails(
        productId: productId,
        lang: lang,
      );

      if (isClosed) return;

      _lastProduct = product;
      emit(ProductDetailsSuccess(product: product));
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(ProductDetailsError(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(ProductDetailsError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ProductDetailsError(message: errorMessage));
    }
  }

  Future<void> updateProduct({
    required int productId,
    required String lang,
    required Map<String, dynamic> data,
  }) async {
    if (isClosed) return;

    emit(ProductDetailsUpdating());
    try {
      final product = await _repository.updateProduct(
        productId: productId,
        lang: lang,
        data: data,
      );

      if (isClosed) return;

      emit(ProductDetailsUpdateSuccess(product: product));
      // Refresh product details after update
      await getProductDetails(productId: productId, lang: lang);
    } on DioException catch (e) {
      if (isClosed) return;

      if (e.response?.statusCode == 401) {
        final errorMessage =
            e.response?.data?['message'] as String? ??
            e.error?.toString() ??
            'Unauthenticated.';
        emit(ProductDetailsUpdateError(message: errorMessage));
      } else {
        final errorMessage = DioErrorUtils.getErrorMessage(e);
        emit(ProductDetailsUpdateError(message: errorMessage));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ProductDetailsUpdateError(message: errorMessage));
    }
  }

  Future<void> deleteProduct({
    required int productId,
    required String lang,
  }) async {
    if (isClosed) return;

    emit(ProductDetailsDeleting());
    try {
      await _repository.deleteProduct(
        productId: productId,
        lang: lang,
      );

      if (isClosed) return;

      emit(ProductDetailsDeleteSuccess());
    } on DioException catch (e) {
      if (isClosed) return;

      final errorMessage = e.response?.statusCode == 401
          ? (e.response?.data?['message'] as String? ??
              e.error?.toString() ??
              'Unauthenticated.')
          : DioErrorUtils.getErrorMessage(e);
      emit(ProductDetailsDeleteError(message: errorMessage));
      if (_lastProduct != null) {
        emit(ProductDetailsSuccess(product: _lastProduct!));
      }
    } catch (e) {
      if (isClosed) return;

      final errorMessage = DioErrorUtils.getErrorMessage(e);
      emit(ProductDetailsDeleteError(message: errorMessage));
      if (_lastProduct != null) {
        emit(ProductDetailsSuccess(product: _lastProduct!));
      }
    }
  }
}

