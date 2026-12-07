import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/view/credit_card_section/widgets/card_details.dart';
import 'package:flutter_application_1/view/credit_card_section/widgets/card_number_format.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CridetCardShap extends StatefulWidget {
  const CridetCardShap({super.key, required this.cardNumber, required this.cardName,
   required this.cardExp, });

 
  final TextEditingController cardNumber;
  final TextEditingController cardName;
  final TextEditingController cardExp;


  @override
  State<CridetCardShap> createState() => _CridetCardShapState();
}

class _CridetCardShapState extends State<CridetCardShap> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(height: 240.h,
    width: 354.w,
      child: Stack(children: [
         Positioned.fill(
            child: Image.asset(
              AssetsData.rectangle,
              fit: BoxFit.fill,
            ),
          ),
        Positioned(right:0,child: Image.asset(AssetsData.masks,width: 233,)),
        Positioned(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical:15,horizontal: 16),
            child: Column(mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Row(children: [
                
                Spacer(),
                Image.asset(AssetsData.twoCircels,height:48,width:48,),
              ],),
              SizedBox(height: 43,),
    CardDetails(controller:widget.cardNumber, isCardNum:true,),
               SizedBox(height:37.h,),
               Row(children: [
                CardDetails(controller: widget.cardName, isCardNum: false,),
                Spacer(),
              CardDetails(controller: widget.cardExp, isCardNum: false,),
              ],),
            ],),
          ),
        )
      ],),
    );
  }
}
