import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/model/products_model.dart';
import 'package:flutter_application_1/view/details_section/details_screen/details_widget/details_counter.dart';
import 'package:flutter_application_1/view/favorite_section/favorit_widget/favorite_bottom_sheet.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavoriteProductsCard extends StatelessWidget {
    const FavoriteProductsCard({super.key, required this.product,required this.isFavorite});
  final ProductModel product;
  final bool isFavorite;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 145.h,
      padding: EdgeInsets.symmetric(horizontal:14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.productsBackgroundColor,
        borderRadius: BorderRadius.circular(7.r),),
      child: Row(
        children: [
          SizedBox(
            width: 105.w,
            height: 125.h,
            child:  Image.network(
              product.image,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.image_not_supported,
                  size: 40,
                );})),
          SizedBox(width: 18.w),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical:15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.title.copyWith(
                      fontSize: 16,
                      color: AppColors.primaryColors,
                      letterSpacing: -0.3),),
                  SizedBox(height: 8.h),
                  Text(
                    product.category.name,
                    style: AppTextStyle.inputTextStyle.copyWith(
                      fontSize: 11,
                      overflow: TextOverflow.ellipsis,)),],),
            ) ),
                    SizedBox(width: 28.w,),
          SizedBox(
            width: 85.w,
            height: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical:15),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '\$',
                          style: AppTextStyle.title.copyWith(
                            fontSize: 19,
                            color: AppColors.titleColor), ),
                        TextSpan(
                          text: product.price.toInt().toString(),
                          style: AppTextStyle.title.copyWith(
                            fontSize: 19,
                            color: AppColors.titleColor,
                          ),
                        ),
                        TextSpan(
                          text: '.00 ',
                          style: AppTextStyle.title.copyWith(
                            fontSize: 15,
                            color: AppColors.titleColor,
                          ),
                        ),
                        TextSpan(
                          text: 'USD',
                          style: AppTextStyle.title.copyWith(
                            fontSize: 13,
                            color: AppColors.titleColor,),),],),),
                ),
                SizedBox(height:30.h),
                  Expanded(child:isFavorite?
                  IconButton(onPressed: () => showCheckoutBottomSheet(context),icon:Icon(Icons.arrow_forward, size: 22,)): FittedBox(
          fit: BoxFit.scaleDown,
          child: DetailsCounter(isFavorite:false,),
        ),),],),),], ));}}
