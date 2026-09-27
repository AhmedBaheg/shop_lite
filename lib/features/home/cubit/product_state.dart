part of 'product_cubit.dart';

@immutable
sealed class ProductState {}

final class ProductInitial extends ProductState {}
final class ProductLoading extends ProductState {}
final class ProductSuccess extends ProductState {
  final List<ProductModel> productList;

  new({required this.productList});
}
final class ProductFailure extends ProductState {
  final String errorMessage;

  new({required this.errorMessage});
}
