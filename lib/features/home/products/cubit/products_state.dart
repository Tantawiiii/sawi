part of 'products_cubit.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsSuccess extends ProductsState {
  final List<ProductModel> products;
  final ProductsPagination pagination;

  ProductsSuccess({
    required this.products,
    required this.pagination,
  });
}

class ProductsError extends ProductsState {
  final String message;

  ProductsError({required this.message});
}

