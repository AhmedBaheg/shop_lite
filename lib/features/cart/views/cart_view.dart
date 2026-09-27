import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_lite/core/widgets/app_button.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_text_styles.dart';
import '../cubits/cart_cubit.dart';
import '../widgets/cart_item_widget.dart';
import '../widgets/cart_summary_card.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  final int tax = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text("Your Cart", style: AppTextStyles.headlineLarge),
        automaticallyImplyLeading: false,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              context.read<CartCubit>().clearCart();
            },
            icon: Icon(Icons.delete_rounded),
            color: AppColors.error,
            padding: EdgeInsets.zero,
          ),
        ],
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartSuccess) {
            final cartList = state.cartList;
            final price = context.read<CartCubit>().totalPrice();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ListView.builder(
                      itemCount: cartList.length,
                      itemBuilder: (context, index) {
                        final model = cartList[index];
                        return CartItemWidget(model: model);
                      },
                    ),
                  ),
                ),
                SizedBox(height: 16),
                CartSummaryCard(price: price, tax: tax),
                SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: AppButton(
                    onPressed: () {},
                    text: 'Checkout',
                    icon: Icons.shopping_cart_checkout_rounded,
                  ),
                ),
                SizedBox(height: 16),
              ],
            );
          } else if (state is CartFailure) {
            return Center(child: Text(state.errorMessage));
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
