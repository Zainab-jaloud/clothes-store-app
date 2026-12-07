import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/home_section/controller/products_controller.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
class HomeHeader extends StatefulWidget {
  const HomeHeader({super.key, required this.controller});
final ProductsController controller;
  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Row(spacing: 24,
        children: [
           Text('Geeta.',style:AppTextStyle.title,),
            Spacer(),
            GestureDetector(onTap: () => Get.toNamed(AppRoutes.notifications),child: SvgPicture.asset(AssetsData.notificaton))  ,       
            GestureDetector(onTap: () => Get.toNamed(AppRoutes.myCart),child: SvgPicture.asset(AssetsData.shoppingBag))  ,         
            GestureDetector(onTap: () {
              Get.toNamed(AppRoutes.favorite);
            },child: SvgPicture.asset(AssetsData.heart))  ,       
            GestureDetector(onTap: () => Get.toNamed(AppRoutes.search),
            child: SvgPicture.asset(AssetsData.search)) ,
            InkWell(onTap: () {
              Scaffold.of(context).openEndDrawer();
            },child: SvgPicture.asset(AssetsData.menu)) ,
            
            ]));      
  }
}