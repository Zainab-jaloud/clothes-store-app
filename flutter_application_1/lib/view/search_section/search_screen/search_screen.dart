import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/home_section/controller/products_controller.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/view/home_section/home_widget/loading_product_section.dart';
import 'package:flutter_application_1/view/search_section/search_widget/search_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProductsController>();

    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(Icons.arrow_back),
        ),
        title: Text(
          'Find Products',
          style: AppTextStyle.title.copyWith(
            fontSize: 17,
            color: AppColors.titleColor,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 18,
            horizontal: 30,
          ),
          child: Column(
            children: [
              SearchTextField(
                
                onChanged: controller.searchProducts,
              ),

              SizedBox(height: 16.h),

              Obx(() {
                return Column(
                  children: [
                    Text(
                      '${controller.products.length} Items found'
                      '${controller.searchQuery.value.isEmpty ? '' : ' for “${controller.searchQuery.value}”'}',
                      style: AppTextStyle.inputTextStyle.copyWith(
                        color: AppColors.categoryColor,
                      ),
                    ),

                    SizedBox(height: 21.h),

                    if (controller.searchQuery.value.isNotEmpty)
                      ProductsSection(
                        controller:  controller,
                       products: controller.products.toList(),
                      ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}