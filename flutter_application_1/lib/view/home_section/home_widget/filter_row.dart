import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class FilterRow extends StatelessWidget {
  const FilterRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 24, 18, 12),
      child: Row(
        children: [
           Text(
            'FILTER & SORT',
            style:AppTextStyle.title.copyWith(fontSize: 15)
          ),

           SizedBox(width: 15.w),

       SvgPicture.asset(AssetsData.filter),

          const Spacer(),

          const Icon(
            Icons.grid_view_outlined,
            size: 25,
          ),

            SizedBox(width: 10.w),

          Container(
            width: 21,
            height: 21,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
  }
