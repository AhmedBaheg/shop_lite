import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_text_styles.dart';
import '../../home/model/product_model.dart';

class ProductInfoSection extends StatelessWidget {
  const ProductInfoSection({super.key, required this.model});

  final ProductModel model;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          model.title ?? 'No title',
          style: AppTextStyles.headlineLarge,
        ),
        SizedBox(height: 8),
        Text(
          '\$${model.price.toString()}',
          style: AppTextStyles.price,
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.star_rate_rounded, color: AppColors.rating),
            Text(
              "${model.rating.toString()} (${model.reviews?.length
                  .toString()} Reviews)",
              style: AppTextStyles.bodyMedium.copyWith(fontSize: 16),
            ),
          ],
        ),
        SizedBox(height: 16),
        Text("Description", style: AppTextStyles.titleMedium),
        SizedBox(height: 8),
        Text(
          model.description ?? 'No description',
          style: AppTextStyles.bodyMedium,
        ),
      ],
    );
  }
}
