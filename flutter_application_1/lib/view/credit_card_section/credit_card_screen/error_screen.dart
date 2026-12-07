import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:get/get.dart';
 

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: InkWell(onTap: () => Get.back(),child: Icon(Icons.arrow_back)),),
      body: SingleChildScrollView(
        child: Center(
          child:Column(crossAxisAlignment: CrossAxisAlignment.center,
            children: [SizedBox(width:200,child: Image.asset(AssetsData.error)),
            SizedBox(height:38,),
            Text('Oh Snap! Order Failed',style: AppTextStyle.title,),
            SizedBox(height:14,),
            Text("Looks like something went wrong\nwhile processing your request."),
            SizedBox(height: 62,),
            AppButton(title: 'Please Try Again', ontap:(){Get.toNamed(AppRoutes.addCard);}, icon:false),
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