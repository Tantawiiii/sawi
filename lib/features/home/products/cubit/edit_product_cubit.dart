import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/dio_error_utils.dart';
import '../models/product_details_model.dart';
import '../repository/product_details_repository.dart';

part 'edit_product_state.dart';

class EditProductCubit extends Cubit<EditProductState> {
  final ProductDetailsRepository _repository;

  EditProductCubit({required ProductDetailsRepository repository})
    : _repository = repository,
      super(EditProductInitial());

  Future<void> loadProduct(int productId) async {
    if (isClosed) return;

    emit(EditProductLoading());
    try {
      final product = await _repository.getProductDetails(productId: productId, lang: "");

      if (isClosed) return;

      emit(EditProductLoaded(product: product));
    } on DioException catch (e) {
      if (isClosed) return;

      final errorMessage =
          e.response?.data?['message'] as String? ??
          DioErrorUtils.getErrorMessage(e);
      emit(EditProductError(message: errorMessage));
    } catch (e) {
      if (isClosed) return;

      emit(EditProductError(message: DioErrorUtils.getErrorMessage(e)));
    }
  }
}
