import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ignore: must_be_immutable
class AppButton extends StatefulWidget {
     AppButton({super.key, required this.title, required this.ontap, 
      this.color,this.titleColor,this.boarderColor, required this.icon,this.svgIcon});
final String title;
String ?svgIcon;
final VoidCallback ontap;
final bool icon;
  Color ?color;
 Color ?titleColor;
 Color ?boarderColor;
  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:345.w,  
      height: 54,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:widget.color??AppColors.primaryColors,
            side:  BorderSide(
      color:widget.boarderColor??AppColors.primaryColors,
      width:3,
    ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(56), 
          ),
          //elevation: 4, 
        ),
        onPressed:widget.ontap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children:  [
      SizedBox(height:17,child:widget.icon? SvgPicture.asset(widget.svgIcon??AssetsData.shoppingBag,
      colorFilter: ColorFilter.mode(Colors.white,BlendMode.srcIn),):SizedBox()),
            SizedBox(width: 12),
            Text(
            widget.title,
              style:AppTextStyle.title.copyWith(fontSize:12,color:widget.titleColor??Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}