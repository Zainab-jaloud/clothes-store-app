import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/view/details_section/details_screen/details_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({
    super.key,
    required this.widget,
  });

  final DetailsScreen widget;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [Text('Geeta Mens',style:AppTextStyle.detailTitle,),
      Text( widget.product.title.length > 14
      ? widget.product.title.substring(0, 14)
      : widget.product.title,style: AppTextStyle.title.copyWith(fontSize: 24),),
      SizedBox(height:2,),
      Row(spacing: 5,
        children: [
           SvgPicture.asset(AssetsData.star1),
           SvgPicture.asset(AssetsData.star1),
           SvgPicture.asset(AssetsData.star1),
           SvgPicture.asset(AssetsData.star1),
           SvgPicture.asset(AssetsData.star5),
           SizedBox(width: 10,),
           Text('(4.5)',style: AppTextStyle.description.copyWith(fontSize: 12),)
        ],
      )],),
      Spacer(),
       Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '\$',
                          style: AppTextStyle.title.copyWith(
                            fontSize: 19,
                            color: AppColors.titleColor), ),
                        TextSpan(
                          text: widget.product.price.toInt().toString(),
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
    ],);
  }
}

 