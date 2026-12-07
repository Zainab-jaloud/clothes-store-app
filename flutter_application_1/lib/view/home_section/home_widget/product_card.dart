import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/model/products_model.dart';
import 'package:flutter_application_1/view/favorite_section/favorite_controller/favorite_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onDelete,
  });

  final ProductModel product;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.find<FavoriteController>();

    return Column(
      children: [
        Stack(
          children: [
            GestureDetector(
              onTap: () {
                Get.toNamed(
                  '/details',
                  arguments: product,
                );
              },
              child: Container(
                height: 245.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: AppColors.productsBackgroundColor,
                ),
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),  
               child: Image.network(
                   product.image,
                     fit: BoxFit.cover,
                    height: 245.h,
                     width: double.infinity,
                      errorBuilder: 
                      (context, error, stackTrace) {return const Icon(
                      Icons.image_not_supported,
                    size: 30,);},))),)),
// Favorite
              Positioned(
              top: 20,
              right: 18,
              child: Obx(() {
                final isFavorite =
                    favoriteController.isFavorite(product);

                return InkWell(
                  onTap: () {
                    favoriteController.toggle(product);
                  },
                  child: SvgPicture.asset(
                    AssetsData.heart,
                    colorFilter: ColorFilter.mode(
                      isFavorite
                          ? Colors.red
                          : Colors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                );
              }),
            ),

            // Delete
            Positioned(
              top: 10,
              left: 18,
              child: IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete),
              ),
            ),
          ],
        ),

        SizedBox(height: 18.h),

        Text(
          product.title.length > 14
              ? product.title.substring(0, 14)
              : product.title,
          style: AppTextStyle.title.copyWith(
            fontSize: 17,
            letterSpacing: -0.01,
          ),
        ),

        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '\$',
                style: AppTextStyle.title.copyWith(
                  fontSize: 19,
                  color: AppColors.categoryColor,
                ),
              ),
              TextSpan(
                text: product.price.toInt().toString(),
                style: AppTextStyle.title.copyWith(
                  fontSize: 19,
                  color: AppColors.categoryColor,
                ),
              ),
              TextSpan(
                text: '.00 ',
                style: AppTextStyle.title.copyWith(
                  fontSize: 15,
                  color: AppColors.categoryColor,
                ),
              ),
              TextSpan(
                text: 'USD',
                style: AppTextStyle.title.copyWith(
                  fontSize: 13,
                  color: AppColors.categoryColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}