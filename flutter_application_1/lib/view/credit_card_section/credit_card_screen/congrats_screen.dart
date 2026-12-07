import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:get/get.dart';
 
class CongratsScreen extends StatelessWidget {
  const CongratsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: InkWell(onTap: () => Get.toNamed(AppRoutes.home),child: Icon(Icons.arrow_back)),),
      body: SingleChildScrollView(
        child: Center(
          child:Column(crossAxisAlignment: CrossAxisAlignment.center,
            children: [SizedBox(width: 332,child: Image.asset(AssetsData.congrat)),
            SizedBox(height:38,),
            Text('Congrats! Your Order has\n been placed',style: AppTextStyle.title,),
            SizedBox(height:40,),
            Text("Your items has been placcd and is on\n it’s way to being processed"),
            SizedBox(height: 62,),
            AppButton(title:'Track Order', ontap:(){}, icon:true,svgIcon:AssetsData.truck,),
            SizedBox(height: 16,),
            AppButton(title: 'Continue shopping', ontap:(){Get.toNamed(AppRoutes.home);}, icon:false),
             SizedBox(height: 19,),
             InkWell(onTap: () => Get.toNamed(AppRoutes.home),
               child: Row(spacing: 5,mainAxisAlignment:MainAxisAlignment.center,children: [Icon(Icons.arrow_back),
               Text('Back to home')],),
             ),
             SizedBox(height: 70,)

            ],
          ),
        ),
      ),
    );
  }
}