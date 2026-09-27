import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_lite/core/utils/app_colors.dart';
import 'package:shop_lite/core/utils/app_text_styles.dart';

import '../../cart/cubits/cart_cubit.dart';
import '../../cart/views/cart_view.dart';
import '../model/product_model.dart';
import 'product_image.dart';

class ProductItemWidget extends StatelessWidget {
  const ProductItemWidget({super.key, required this.model});

  final ProductModel model;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Card(
        margin: EdgeInsets.symmetric(vertical: 10),
        color: AppColors.card,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ProductImage(image: model.images![0]),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      model.title ?? 'No title',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.titleLarge,
                    ),
                    Text("\$${model.price}", style: AppTextStyles.priceSmall),
                    Row(
                      children: [
                        Icon(Icons.star_rate_rounded, color: AppColors.rating),
                        Text(
                          "${model.rating.toString()} (${model.reviews?.length.toString()} Reviews)",
                          style: AppTextStyles.bodyMedium,
                        ),
                        Spacer(),
                        IconButton(onPressed: (){
                          context.read<CartCubit>().addToCart(model);
                          Navigator.push(context, MaterialPageRoute(builder: (context) => CartView()));
                        }, icon: Icon(Icons.add_shopping_cart_rounded, color: AppColors.primary,),)
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

