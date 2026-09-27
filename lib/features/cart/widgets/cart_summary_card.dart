import 'package:flutter/material.dart';
import 'package:shop_lite/core/utils/app_colors.dart';

import '../../../core/utils/app_text_styles.dart';
import 'price_summary_row.dart';

class CartSummaryCard extends StatelessWidget {
  const new({super.key, required this.price, required this.tax});

  final double price;
  final int tax;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      width: double.infinity,
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 20),
        color: AppColors.card,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              PriceSummaryRow(
                title: "Subtotal",
                price: "${price.toStringAsFixed(2)}\$",
              ),
              PriceSummaryRow(title: "Tax", price: "$tax\$"),
              Divider(color: AppColors.grey, thickness: 1),
              PriceSummaryRow(
                title: "Total",
                price: "${(price + tax).toStringAsFixed(2)}\$",
                style: AppTextStyles.headlineLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
