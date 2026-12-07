  import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';

Widget buildCategory({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            title,
            style: AppTextStyle.title.copyWith(
              fontSize: 17,
              color: isSelected
                  ? AppColors.primaryColors
                  : AppColors.categoryColor,
            ),
          ),
          const SizedBox(height: 7),
          AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            width: isSelected ? 20 : 0,
            height: 2.5,
            color: AppColors.primaryColors,
          ),
        ],
      ),
    );
  }
