import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';

class CvvTextField extends StatelessWidget {
  const CvvTextField({
    super.key, required this.label, required this.controller, this.validator,
  });
final String label;
final String? Function(String?)? validator; 
final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [Text(label,style:AppTextStyle.title.copyWith(fontSize: 14) ),
      SizedBox(height: 4,),
        SizedBox(width: 155,height: 52,
          child: TextFormField(
            validator:validator,
           controller: controller,
            decoration:InputDecoration(
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color:AppColors.grey1Color,width: 1)),
              // labelText: 'Expired',
              // labelStyle:AppTextStyle.optionLabelStyle.copyWith(color: AppColors.titleColor)
            ),
          ),
        ),
      ],
    );
  }
}