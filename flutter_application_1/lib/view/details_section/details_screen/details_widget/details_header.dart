import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/model/products_model.dart';
import 'package:flutter_application_1/view/favorite_section/favorite_controller/favorite_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class DetailsHeader extends StatelessWidget {
  const DetailsHeader({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final favoriteController = Get.find<FavoriteController>();

    return Padding(
      padding: EdgeInsets.only(
        left: 17.w,
        right: 17.w,
        top: 25.h,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back,
              size: 21.sp,
              color: Colors.black,
            ),
          ),

          SizedBox(width: 300.w),

          Obx(() {
            final isFavorite =
                favoriteController.isFavorite(product);

            return GestureDetector(
              onTap: () {
                favoriteController.toggle(product);
              },
              child: Container(
                width: 34.w,
                height: 34.w,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: SvgPicture.asset(
                    AssetsData.heart,
                    colorFilter: ColorFilter.mode(
                      isFavorite
                          ? Colors.red
                          : Colors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}