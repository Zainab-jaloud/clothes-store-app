import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';

class AppTextStyle{
   static TextStyle title=TextStyle(
    color:Colors.black,
    fontSize: 26,
    fontWeight:FontWeight.w900,fontFamily: 'Lato',
 );
   static TextStyle  inputTextStyle=TextStyle(
    color:AppColors.searchInputColor,
    fontSize: 14,
    fontWeight:FontWeight.w700,fontFamily: 'Lato',
 );
   static TextStyle detailTitle=TextStyle(
    color:Colors.black,
    fontSize: 14,
    fontWeight:FontWeight.w400,fontFamily: 'Lato',
 );
   static TextStyle descriptionTitle=TextStyle(
    color:Colors.black,
    fontSize: 11,
    fontWeight:FontWeight.w800,fontFamily: 'Lato',
 );
   static TextStyle description=TextStyle(
    color:Colors.grey,
    fontSize: 14,
    fontWeight:FontWeight.w500,fontFamily: 'Lato',
 );
}