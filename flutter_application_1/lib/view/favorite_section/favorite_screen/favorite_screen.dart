import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/view/favorite_section/favorit_widget/favorite_products_card.dart';
import 'package:flutter_application_1/view/favorite_section/favorite_controller/favorite_controller.dart';
import 'package:flutter_application_1/view/my_cart_section/my_cart_controller/my_cart_controller.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';


class FavoriteScreen extends StatelessWidget {
   const FavoriteScreen({super.key,});


 
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FavoriteController>();
    final cartController = Get.find<CartController>();
      
    return Scaffold(
      appBar: AppBar(
         leading: InkWell(onTap: () {
          Get.back();
        },child: Icon(Icons.arrow_back)),
      title: Text('Favorite',style: AppTextStyle.title.copyWith(fontSize: 17,color: AppColors.titleColor),),
      centerTitle: true,
      ),
      body:Obx(() {
  final favorites = controller.favorites;

  return
       favorites.isEmpty
          ? const Center(
              child: Text('No favorite products'),
            ): 
      SingleChildScrollView(
        child: Padding(padding:EdgeInsets.symmetric(vertical: 30,horizontal: 18),
        child: ListView.separated( itemCount: favorites.length,
            shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),  itemBuilder: (context, index) {
          final product = favorites[index];
          return FavoriteProductsCard(product: product, isFavorite: true,);
        }, separatorBuilder: (BuildContext context, int index) { return SizedBox(height:20.h,); },
     
    
    )));}),
      
   floatingActionButton:AppButton(title:'ADD ALL TO CART', 
   ontap: (){ cartController.addAll(controller.favorites);
   ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('ADD To Cart successful!'),
        duration: Duration(seconds: 2),
      ),
    );

 }, icon: true,));
  }
}