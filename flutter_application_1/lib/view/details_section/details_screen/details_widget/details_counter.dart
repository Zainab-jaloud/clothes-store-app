import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DetailsCounter extends StatefulWidget {
  const DetailsCounter({super.key, required this.isFavorite});
final bool isFavorite;
  @override
  State<DetailsCounter> createState() => _DetailsCounterState();
}

class _DetailsCounterState extends State<DetailsCounter> {
  int quantity = 1;
  @override
  Widget build(BuildContext context) {
    return  Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Container(
      height: 32.h,
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () {
              if (quantity > 1) {
                setState(() {
                  quantity--;
                });
              }
            },
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 34,
              minHeight: 32,
            ),
            icon: const Icon(
              Icons.remove,
              size: 16,
            ),
          ),

         
          Text(
            '$quantity',
            style:AppTextStyle.title.copyWith(fontSize: 18)
          ),
          IconButton(
            onPressed: () {
              setState(() {
                quantity++;
              });
            },
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 34,
              minHeight: 32,
            ),
            icon: const Icon(
              Icons.add,
              size: 18,
            ),
          ),
        ],
      ),
    ),

    
   widget.isFavorite? Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        color:AppColors.productsBackgroundColor,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: () {
         
        },
        icon:SvgPicture.asset(AssetsData.share)
      ),
    ):SizedBox()
  ],
);
  }
}