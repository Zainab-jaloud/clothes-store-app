import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/core/router/app_pages.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/view/favorite_section/favorit_widget/favorite_products_card.dart';
import 'package:flutter_application_1/view/my_cart_section/my_cart_controller/my_cart_controller.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MyCartScreen extends StatelessWidget {
  const MyCartScreen({super.key,});

  @override
  Widget build(BuildContext context) {
     final controller = Get.find<CartController>();
    return Scaffold(
      appBar: AppBar(
         leading: InkWell(onTap: () {
          Get.back();
        },child: Icon(Icons.arrow_back)),
      title: Text('My  Cart',style: AppTextStyle.title.copyWith(fontSize: 17,color: AppColors.titleColor),),
      centerTitle: true,
      ),
      body: Obx(() {
       final myCart = controller.cart;

        return
       myCart.isEmpty
          ? const Center(
              child: Text('No products found'),
            ): 
      SingleChildScrollView(
        child: Padding(padding:EdgeInsets.symmetric(vertical: 30,horizontal: 18),
        child: ListView.separated( itemCount: myCart.length,
            shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),  itemBuilder: (context, index) {
          final product = myCart[index];
          return FavoriteProductsCard(product: product, isFavorite: false,);
        }, separatorBuilder: (BuildContext context, int index) { return SizedBox(height:20.h,); },
     
    
        )),
      );},),
   floatingActionButton:AppButton(title:'Go to Checkout', ontap:()=>Get.toNamed(AppRoutes.addCard), icon: true,svgIcon:AssetsData.logOut,), );
  }
}