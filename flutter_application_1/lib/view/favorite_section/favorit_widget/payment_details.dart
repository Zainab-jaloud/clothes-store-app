
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
class PaymentDetails extends StatefulWidget {
  const PaymentDetails({super.key, required this.title, required this.trailing, required this.onTap});
final String title;
final Widget trailing;
final VoidCallback onTap;
  @override
  State<PaymentDetails> createState() => _PaymentDetailsState();
}

class _PaymentDetailsState extends State<PaymentDetails> {
  @override
  Widget build(BuildContext context) {
    return  
   Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
         widget.title,
          style:AppTextStyle.title.copyWith(fontSize: 14)
        ),
        Row(
          children: [
            
              widget.trailing,
               
            const SizedBox(width: 8),
              InkWell(onTap: widget.onTap,
                child: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color:AppColors.primaryColors,
                            ),
              ),
          ],
        ),
      ],
    );
   
}} 