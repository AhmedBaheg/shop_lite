import 'package:flutter/material.dart';
import 'package:shop_lite/core/utils/app_text_styles.dart';

class PriceSummaryRow extends StatelessWidget {
  const PriceSummaryRow({
    super.key,
    required this.title,
    required this.price,
    this.style
  });

  final String title;
  final String price;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: style ?? AppTextStyles.bodyLarge,
        ),
        Text(
          price,
          style: style ?? AppTextStyles.bodyLarge,
        ),
      ],
    );
  }
}