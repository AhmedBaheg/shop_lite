import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_text_styles.dart';
import '../../home/widgets/product_image.dart';
import '../cubits/cart_cubit.dart';
import '../models/cart_model.dart';

class CartItemWidget extends StatelessWidget {
  const new({super.key, required this.model});

  final CartModel model;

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
              ProductImage(image: model.productModel!.images![0]),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      model.productModel?.title ?? 'No title',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.titleLarge,
                    ),
                    Text(
                      "\$${model.productModel?.price}",
                      style: AppTextStyles.priceSmall,
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            if (model.quantity! > 1) {
                              context.read<CartCubit>().decreaseQuantity(
                                model.productModel!,
                              );
                            } else {
                              context.read<CartCubit>().removeItem(
                                model.productModel!,
                              );
                            }
                          },
                          icon: Icon(Icons.remove),
                          color: AppColors.primary,
                          padding: EdgeInsets.zero,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "${model.quantity}",
                          style: AppTextStyles.bodyMedium,
                        ),
                        SizedBox(width: 8),
                        IconButton(
                          onPressed: () {
                            context.read<CartCubit>().increaseQuantity(
                              model.productModel!,
                            );
                          },
                          icon: Icon(Icons.add),
                          color: AppColors.primary,
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16),
              IconButton(
                onPressed: () {
                  context.read<CartCubit>().removeItem(model.productModel!);
                },
                icon: Icon(Icons.delete_outline_rounded),
                color: AppColors.error,
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
