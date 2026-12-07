import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingTwo extends StatelessWidget {
  const OnBoardingTwo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(height: double.infinity, 
        child: Image.asset(AssetsData.onboardingImage,
        fit: BoxFit.cover,width:800,),
         ),Container(height: double.infinity,
      decoration: BoxDecoration(color:Colors.white.withOpacity(0.85))),
         Positioned(top:0,left:5,
       child:SizedBox(width: 150.w,child: Image.asset(AssetsData.shape1))), 
        Positioned(top:0,left:1,
       child:SizedBox(width: 135.w,child: Image.asset(AssetsData.shape2))), 
        Positioned(top: -8,left: -10,
       child:SizedBox(width: 132.w,child: Image.asset(AssetsData.shape3))),
    
    
        
         Positioned(bottom:5,right:0,
       child:SizedBox(width: 150.w,child: Image.asset(AssetsData.shape6))),
        Positioned(bottom:3,right:0,
       child:SizedBox(width: 152.w,child: Image.asset(AssetsData.shape5))),
           Positioned(bottom:0,right:0,
       child:SizedBox(width: 150.w,child: Image.asset(AssetsData.shape4))), 
      
      Positioned(top: 213.h,left: 42.w,child:SvgPicture.asset(AssetsData.shopping)),
      Positioned(top: 232.h,left:70.w,child:SvgPicture.asset(AssetsData.shopping)),
      Positioned(top: 245.h,left: 42.w,child:SvgPicture.asset(AssetsData.shopping)),
       Padding(
         padding: const EdgeInsets.symmetric(horizontal:49,vertical:98),
         child: Column(
         crossAxisAlignment: CrossAxisAlignment.center,
           children: [
           Text('Geeta',
           style:AppTextStyle.title.copyWith(fontSize: 44,color: Colors.black),),
                    SizedBox(height:120 ,),
                    Text('Create your fashion\n    in your own way',style:AppTextStyle.title.copyWith(fontSize: 24,color: Colors.black),),
         SizedBox(height:32 ,),
         Text("Each men and women has their own style, Geeta\n      help you to create your unique style.",
         style:AppTextStyle.inputTextStyle.copyWith(color: Colors.black,),),
          SizedBox(height:49 ,),
          SizedBox(width:222.w,
          child: AppButton(title:'LOG IN', ontap:(){Get.toNamed(AppRoutes.login);}, icon:false,
          titleColor: Colors.black,color:Colors.white.withOpacity(0.60),
          boarderColor: Colors.black,)),
         SizedBox(height: 13.h,),
       Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 22.w,
          child: const Divider(
     color: Colors.black,
     thickness: 1,
          ),
        ),
    
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Text(
     'OR',
     style: AppTextStyle.inputTextStyle.copyWith(color: Colors.black)
          ),
        ),
    
        SizedBox(
          width: 22.w,
          child: const Divider(
     color: Colors.black,
     thickness: 1,
          ),
        ),
      ],
    ),
          SizedBox(height: 13.h,),
          SizedBox(width:222.w,child:AppButton(title:'REGISTER', ontap:(){Get.toNamed(AppRoutes.register);}, icon:false,),) ],),
       )
       ],
    );
  }
}

