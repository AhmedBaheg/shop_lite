import 'package:flutter/material.dart';

import '../../../core/utils/app_colors.dart';
import '../../home/model/product_model.dart';

class ProductImagesSlider extends StatefulWidget {
  const ProductImagesSlider({
    super.key,
    required this.model,
  });

  final ProductModel model;

  @override
  State<ProductImagesSlider> createState() => _ProductImagesSliderState();
}

class _ProductImagesSliderState extends State<ProductImagesSlider> {

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            itemCount:widget.model.images!.length,
            onPageChanged: (value) {
              setState(() {
                currentIndex = value;
              });
            },
            itemBuilder: (context, index) =>
                Image.network(widget.model.images![index]),
          ),
          Positioned(
            bottom: 20,
            child: Row(
              children: List.generate(
                  widget.model.images!.length,
                      (index) => Container(
                    margin: EdgeInsets.symmetric(horizontal: 5),
                    width: currentIndex == index ? 12 : 8,
                    height: currentIndex == index ? 12 : 8,
                    decoration: BoxDecoration(
                      color: currentIndex == index ? AppColors.primary : Colors.white,
                      shape: BoxShape.circle,
                    ),
                  )
              ),
            ),
          ),
        ],
      ),
    );
  }
}