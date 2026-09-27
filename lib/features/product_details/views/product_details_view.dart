import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_lite/features/cart/views/cart_view.dart';

import '../../cart/cubits/cart_cubit.dart';

import '../../home/model/product_model.dart';
import '../../../core/widgets/app_button.dart';
import '../widgets/product_images_slider.dart';
import '../widgets/product_info_section.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key, required this.model});

  final ProductModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProductImagesSlider(model: model),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  SizedBox(height: 16),
                  ProductInfoSection(model: model),
                  Spacer(),
                  AppButton(
                    onPressed: () {
                      context.read<CartCubit>().addToCart(model);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CartView()),
                      );
                    },
                    text: "Add to Cart",
                    icon: Icons.shopping_cart_outlined,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
