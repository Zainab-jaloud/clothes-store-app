import 'package:flutter/material.dart';

import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';

import 'package:flutter_svg/svg.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({
    super.key,
    required this.onChanged,
  });

  final Function(String) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.productsBackgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        style: AppTextStyle.inputTextStyle,
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: AppTextStyle.inputTextStyle,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(15),
            child: SvgPicture.asset(
              AssetsData.search,
              width: 20,
              height: 20,
              fit: BoxFit.contain,
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
        ),
        onChanged: onChanged,
      ),
    );
  }
}