import 'package:flutter/material.dart';

import '../../../core/utils/app_colors.dart';
import '../model/product_model.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
     required this.image,
  });

  // final ProductModel model;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Image.network(image),
    );
  }
}
