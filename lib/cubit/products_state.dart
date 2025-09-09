// cubit/products_state.dart
part of 'products_cubit.dart';

abstract class ProductsState {
  const ProductsState();
}

class ProductsInitial extends ProductsState {
  const ProductsInitial();
}

class ProductsLoading extends ProductsState {
  const ProductsLoading();
}

class ProductsSuccess extends ProductsState {
  final List<Product> products;
  const ProductsSuccess(this.products);
}

class ProductsError extends ProductsState {
  final String message;
  const ProductsError(this.message);
}
