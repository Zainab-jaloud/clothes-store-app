import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/view/favorite_section/favorit_widget/payment_details.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:go_router/go_router.dart';

void showCheckoutBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent.withOpacity(0.25),
    builder: (context) {
      return Container(height:0.65.sh,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white, 
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(spacing:5,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                  Text(
                  'Checkout',
                  style:AppTextStyle.title.copyWith(fontSize: 18)
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const Divider(color: Colors.black12, thickness: 1),
            const SizedBox(height: 10),

           
            PaymentDetails(
              title: 'Delivery',
             
              onTap: () {}, trailing:Text('Select Method',style:AppTextStyle.title.copyWith(fontSize: 14,color: AppColors.primaryColors)),
            ),
            const Divider(color: Colors.black12, height: 24),

        
             PaymentDetails(
              title: 'Pament',  
              onTap: () {Get.toNamed(AppRoutes.addCard);}, trailing: SvgPicture.asset(AssetsData.miniCard),
            ),
            const Divider(color: Colors.black12, height: 24),
 
            PaymentDetails(
              title: 'Promo Code',
              onTap: () {}, trailing: Text('Pick discount',style:AppTextStyle.title.copyWith(fontSize: 14,color: AppColors.primaryColors)),
            ),
            const Divider(color: Colors.black12, height: 24),

       
            PaymentDetails(
              title: 'Total Cost',
              onTap: () {}, trailing:Text('Total Cost',style:AppTextStyle.title.copyWith(fontSize: 14,color: AppColors.primaryColors)),
            ),
            const SizedBox(height: 20),

        
              Center(
              child: Text(
                'By placing an order you agree to our\nTerms And Conditions.',
                textAlign: TextAlign.center,
                style:AppTextStyle.detailTitle.copyWith(fontSize: 12,color: AppColors.categoryColor)
              ),
            ),
            const SizedBox(height: 20),

            // زر Place Order
           AppButton(title:'PLACE ORDER', ontap:(){}, icon:true,svgIcon:AssetsData.truck,),
            const SizedBox(height: 10),
          ],
        ),
      );
    },
  );
}

 

 