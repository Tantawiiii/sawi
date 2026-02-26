part of 'edit_product_cubit.dart';

abstract class EditProductState {}

class EditProductInitial extends EditProductState {}

class EditProductLoading extends EditProductState {}

class EditProductLoaded extends EditProductState {
  final ProductDetailsModel product;

  EditProductLoaded({required this.product});
}

class EditProductError extends EditProductState {
  final String message;

  EditProductError({required this.message});
}
