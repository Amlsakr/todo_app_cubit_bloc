part of 'product_cubit.dart';

@immutable
sealed class ProductState extends Equatable {
  @override
  List<Object> get props => [];
}

final class ProductLoading extends ProductState {}

final class ProductsLoaded extends ProductState {
  final List<ProductModel> products;

  ProductsLoaded(this.products);
  @override
  List<Object> get props => [products];
}

final class ProductsError extends ProductState {
  final String error;

  ProductsError(this.error);
  @override
  List<Object> get props => [error];
}
