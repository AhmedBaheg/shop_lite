import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_lite/core/utils/app_colors.dart';
import 'package:shop_lite/core/utils/app_text_styles.dart';

import '../../product_details/views/product_details_view.dart';
import '../cubit/product_cubit.dart';
import '../widgets/product_item_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductCubit()..fetchProducts(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: Text("Explore Products", style: AppTextStyles.headlineLarge),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: BlocBuilder<ProductCubit, ProductState>(
            builder: (context, state) {
              final productList = context.read<ProductCubit>().productList;
              if (state is ProductSuccess) {
                return ListView.builder(
                  itemCount: productList.length,
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () async {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailsView(
                            model: productList[index],
                          ),
                        ),
                      );
                    },
                    child: ProductItemWidget(
                      model: productList[index],
                    ),
                  ),
                );
              } else if (state is ProductFailure) {
                return Center(child: Text(state.errorMessage));
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          ),
        ),
      ),
    );
  }
}
