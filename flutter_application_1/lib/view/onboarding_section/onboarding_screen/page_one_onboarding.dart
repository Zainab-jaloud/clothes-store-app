import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingOne extends StatelessWidget {
  const OnBoardingOne({
    super.key,
    required this.controller,
  });

  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
        height: double.maxFinite,  
        child: ClipRRect(
          child: Image.asset(AssetsData.geeta,fit: BoxFit.cover,)),),
      Positioned(bottom:190.h,left:60.w,child:Text('Geeta',
      style: AppTextStyle.title.copyWith(fontSize: 104.sp,color: Colors.white),),),
      Positioned(bottom:119.h,left: 90.w,child:SizedBox(width: 220.w,height: 54.h,
      child: AppButton(title:'SHOP NOW', ontap:(){controller.jumpToPage(1);},
      color:Colors.white.withOpacity(0.24),
      boarderColor: Colors.white, icon:false,))),
    Positioned(bottom:49.h,left:170.w,
      child: SmoothPageIndicator(
            controller: controller,
            count: 2,
            effect: const ExpandingDotsEffect(activeDotColor: Colors.white,
        dotColor: Colors.white,
        dotHeight:5,
        dotWidth:5,
        spacing: 6,
        expansionFactor:8,),
          ),
    ),     ],
    );
  }
}