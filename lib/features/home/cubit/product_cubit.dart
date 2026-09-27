import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/product_model.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());

  final Dio dio = Dio();

  List<ProductModel> productList = [];

  Future<void> fetchProducts() async {
    emit(ProductLoading());

    try {
      final response = await dio.get('https://dummyjson.com/products');

      productList = (response.data['products'] as List)
          .map((product) => ProductModel.fromJson(product))
          .toList();

      emit(ProductSuccess(productList: productList));
    } catch (e) {
      emit(ProductFailure(errorMessage: e.toString()));
    }
  }
}
