
// ignore: library_prefixes
import 'package:dartz/dartz.dart'    ;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/view/credit_card_section/widgets/card_number_format.dart';
import 'package:flutter_application_1/view/credit_card_section/widgets/credit_card_shape.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardDetails extends StatelessWidget {
  const CardDetails({
    super.key,
    required this.controller, required this.isCardNum,
  });

  final TextEditingController controller;
final bool isCardNum;
  @override
  Widget build(BuildContext context) {
    return SizedBox(width:isCardNum?
    316.w:122.w,height:isCardNum?35.h:20,
      child: TextField(  readOnly: true,
        enabled: false,
        controller:controller,
        keyboardType:isCardNum?
         TextInputType.number:TextInputType.text,
        inputFormatters: [
      CardNumberFormatter(),
      LengthLimitingTextInputFormatter(26),
          ],
        style: AppTextStyle.detailTitle.copyWith(
      color:Colors.white,
       fontSize:isCardNum?26:15,
        ),
        
        decoration:   InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical:26,horizontal:19),
         border:InputBorder.none,
      hintText: isCardNum?
      '0000  0000  0000  0000 ':'enter info',
          
      hintStyle: TextStyle(fontSize:isCardNum?26:15, 
        color: Colors.white,
      ),
        ),
      ),
    );
  }
}