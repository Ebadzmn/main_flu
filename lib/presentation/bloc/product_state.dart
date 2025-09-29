part of 'product_bloc.dart';

sealed class ProductState extends Equatable {
  const ProductState();
  
  @override
  List<Object> get props => [];
}

final class ProductInitial extends ProductState {}
final class ProductLoading extends ProductState {}
final class LoadProduct extends ProductState {
  final List<ProductEntities> products;

  LoadProduct(this.products);
    @override
  List<Object> get props => [products];
}
final class ProductError extends ProductState {
  final String message;

  ProductError(this.message);
    @override
  List<Object> get props => [message];
}
