import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LogInWelcomWidget extends StatelessWidget {
  const LogInWelcomWidget({
    super.key, required this.title, required this.description, required this.pageName, required this.size,
  });
final String title;
final String description;
final String pageName;
final double size;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: size.sh,
      decoration: BoxDecoration(
      gradient:  LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.primaryColors,
    AppColors.secondaryColors,
    ],
        ),
      ),
      child: Stack(
        children: [
    Positioned(
      right: 6.w,
      bottom:15,
      child: Image.asset(
        AssetsData.fashion,
        width: 150.w,
        height: 382.h,
        fit: BoxFit.contain,
      ),
    ),
    Positioned(
      right: 36.w,
      bottom:15,
      child: Image.asset(
        AssetsData.shadow,
        width: 180.w,
        height: 382.h,
        fit: BoxFit.contain,
      ),
    ),
    
    Positioned(
      left:5.w,
      top:20.h,
      child:IconButton(onPressed:(){}, icon:Icon(Icons.arrow_back,color:Colors.white,))
    ),
       Positioned(top: 150,left:22,
         child: Column(crossAxisAlignment: CrossAxisAlignment.start,
     children: [Text(title,style:AppTextStyle.title.copyWith(color: Colors.white,fontSize: 24)),
      SizedBox(height: 30,),
      Text(description,
      style: AppTextStyle.inputTextStyle.copyWith(color: Colors.white),),
      SizedBox(height: 95,),
      Text(pageName,style: AppTextStyle.title.copyWith(color: Colors.white,fontSize:18),)
      ],),
       ),
       
       
       
        ],
      ),
    );
  }
}