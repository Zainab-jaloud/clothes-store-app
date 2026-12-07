import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
// import 'package:lucide_icons/lucide_icons.dart';

class AuthTextField extends StatefulWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText; 
  final String? Function(String?)? validator; 
  final ValueChanged<String>? onChanged;
 final String icon;
final List<TextInputFormatter>? inputFormatters;
 
  const AuthTextField({
    super.key,
    required this.controller,
    required this.labelText,
    this.hintText = '',
    this.validator,
    this.onChanged,
    this.inputFormatters, required this.icon,
 
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
 
    

  @override
  void initState() {
    super.initState();
    
    
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, 
      children: [
        Text(widget.labelText, style: AppTextStyle.title.copyWith(fontSize: 14)),
        SizedBox(height: 12.h),
        TextFormField(inputFormatters: widget.inputFormatters,
          controller: widget.controller,
           
          validator: widget.validator,
          style: AppTextStyle.detailTitle.copyWith(fontSize: 12),
          onChanged: widget.onChanged,
          decoration: InputDecoration(
            hintText: widget.hintText, 
            hintStyle: AppTextStyle.detailTitle.copyWith(color: AppColors.hintColor,fontSize: 12),
            contentPadding: EdgeInsets.symmetric(
              horizontal:20.w,
              vertical: 20.h,
            ),
            
            prefixIcon: 
                 IconButton(
                    icon: 
                     Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: SvgPicture.asset(widget.icon,width:24,height:24,),), 
                        onPressed: () {  },),
                     
              
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.boarderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.primaryColors, width: 1),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
            errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(color:Colors.red, width: 1)),
            focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: BorderSide(color:Colors.red, width: 1)),
            errorStyle: TextStyle(color:Colors.red, fontSize: 12),
          ),
        ),
      ],
    );
  }
}