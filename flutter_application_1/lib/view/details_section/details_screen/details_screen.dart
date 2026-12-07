import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/model/products_model.dart';
import 'package:flutter_application_1/view/details_section/details_controller/detail_controller.dart';
import 'package:flutter_application_1/view/details_section/details_screen/details_widget/details_counter.dart';
import 'package:flutter_application_1/view/details_section/details_screen/details_widget/details_header.dart';
import 'package:flutter_application_1/view/details_section/details_screen/details_widget/product_details.dart';
import 'package:flutter_application_1/view/details_section/details_screen/details_widget/read_more_description.dart';
import 'package:flutter_application_1/view/details_section/details_screen/details_widget/select_size.dart';
import 'package:flutter_application_1/view/my_cart_section/my_cart_controller/my_cart_controller.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
 class DetailsScreen extends StatelessWidget {
const DetailsScreen({
super.key, required this.product,  });
final ProductModel product;


 

  @override
  Widget build(BuildContext context) {
      final controller = Get.find<DetailsController>();
    final cartController = Get.find<CartController>();
    var height=MediaQuery.of(context).size.height;
    return Scaffold(
       backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical:55),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color:AppColors.productsBackgroundColor,
                
            ),
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    children: [
                     Stack(children:[ 
Image.network(
  product.image,
  width: double.infinity,
  fit: BoxFit.cover,
  height: 239.h,
  errorBuilder: (context, error, stackTrace) {
    return const Icon(
      Icons.image_not_supported,
      size: 30,
    );
  },
),

                     Positioned(top: 0,child: DetailsHeader(product: product,))]),
                     Container(decoration: BoxDecoration(color: Colors.white,
                     borderRadius: BorderRadius.only(topLeft: Radius.circular(40),
                     topRight: Radius.circular(40))),
                     width: double.infinity,
                     height:height/2,
                     child: SingleChildScrollView(
                       child: Padding(
                         padding: const EdgeInsets.symmetric(horizontal: 30),
                         child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [SizedBox(height: 25,),
                            ProductDetails( widget: DetailsScreen(
                                    product: product,
                                  ),),
                            SizedBox(height:18.h,),
                            DetailsCounter(isFavorite: true,),
                            SizedBox(height: 28.h,),
                           
                         DescriptionDetails(product:  product,),
                         SizedBox(height: 30.h,),
                         SelectSize(),SizedBox(height: 60,),
                     AppButton(
  title: 'ADD TO Cart',
  ontap: () {
   cartController.toggle(product);
  },
  icon: true,
)],
                         ),
                       ),
                     ),)
                   
                    ],
                  ),),
                 
                  ])))),
                  
             );
                  }}

