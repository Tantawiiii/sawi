part of 'product_details_cubit.dart';

abstract class ProductDetailsState {}

class ProductDetailsInitial extends ProductDetailsState {}

class ProductDetailsLoading extends ProductDetailsState {}

class ProductDetailsSuccess extends ProductDetailsState {
  final ProductDetailsModel product;

  ProductDetailsSuccess({required this.product});
}

class ProductDetailsError extends ProductDetailsState {
  final String message;

  ProductDetailsError({required this.message});
}

class ProductDetailsUpdating extends ProductDetailsState {}

class ProductDetailsUpdateSuccess extends ProductDetailsState {
  final ProductDetailsModel product;

  ProductDetailsUpdateSuccess({required this.product});
}

class ProductDetailsUpdateError extends ProductDetailsState {
  final String message;

  ProductDetailsUpdateError({required this.message});
}

class ProductDetailsDeleting extends ProductDetailsState {}

class ProductDetailsDeleteSuccess extends ProductDetailsState {}

class ProductDetailsDeleteError extends ProductDetailsState {
  final String message;

  ProductDetailsDeleteError({required this.message});
}

