import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/home_section/controller/products_controller.dart';
import 'package:flutter_application_1/view/home_section/home_screen/side_bar.dart';
import 'package:flutter_application_1/view/home_section/home_widget/filter_row.dart';
import 'package:flutter_application_1/view/home_section/home_widget/home_add_product_button.dart';
import 'package:flutter_application_1/view/home_section/home_widget/home_header.dart';
import 'package:flutter_application_1/view/home_section/home_widget/loading_product_section.dart';
import 'package:flutter_application_1/view/home_section/home_widget/quick_filter_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
class HomeScreen extends StatefulWidget {
     const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
final ProductsController controller = Get.find<ProductsController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white,
    endDrawer: const CustomDrawer(),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [HomeHeader(controller: controller,),
               SizedBox(height:56.h,),
   Obx(() {
  return QuickFilterBar(
    categories: controller.categories.toList(),
    onCategorySelected: controller.filterByCategory,
  );
}),
  SizedBox(height: 45.h,),
               FilterRow(),
               SizedBox(height: 31,),
          ProductsSection(
    controller: controller,
    products: controller.products,
  )
      
               ])))),),
      floatingActionButton:AddProductButton(controller:  controller,),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}