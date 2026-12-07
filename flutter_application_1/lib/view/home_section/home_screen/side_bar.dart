import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/view/home_section/controller/custom_drawer_controller.dart';
import 'package:flutter_application_1/view/home_section/home_widget/drawer_items.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
 

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
   final drawerController = Get.find<CustomDrawerController>();
    return Drawer(
        shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.zero,
  ),
       width: MediaQuery.of(context).size.width * 0.75,
      child: Container(
        decoration:   BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryColors,AppColors.secondaryColors],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);   
                    },
                  ),
                ),
                const SizedBox(height: 10),

               
                Row(
                  children: [
                      Container(
                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
                    
                       child:ClipRRect(borderRadius: BorderRadius.circular(30),
                       child: Image.asset(AssetsData.person1,width:65,fit: BoxFit.cover,),),
                    ),
                    const SizedBox(width:20),
                    Expanded(
                      child: Obx(
                         () =>
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children:   [
                              Expanded(
                                child: 
                                  Text(
                                   drawerController.username.value,
                                    style:AppTextStyle.title.copyWith(color: Colors.white,fontSize:18),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              Icon(Icons.edit, color: Colors.white70, size: 18),
                            ],
                          ),
                          const SizedBox(height: 4),
                            Text(
                           drawerController.email.value,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      )),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

             
                Expanded(
                  child: ListView(
                    children:   [
                      DrawerItem(icon:SvgPicture.asset(AssetsData.shopping), title: 'Orders'),SizedBox(height: 37,),
                      DrawerItem(icon:SvgPicture.asset(AssetsData.heart,colorFilter: ColorFilter.mode(Colors.white,BlendMode.srcIn),), 
                      title: 'Wishlist'),SizedBox(height: 37,),
                      DrawerItem(icon: SvgPicture.asset(AssetsData.location), title: 'Delivery Address'),SizedBox(height: 37,),
                      DrawerItem(icon: SvgPicture.asset(AssetsData.card2,colorFilter: ColorFilter.mode(Colors.white,BlendMode.srcIn),),
                       title: 'Payment Methods'),SizedBox(height: 37,),
                      DrawerItem(icon: SvgPicture.asset(AssetsData.ticket), title: 'Promo Cord'),SizedBox(height: 37,),
                      DrawerItem(icon: SvgPicture.asset(AssetsData.notificaton,
                      colorFilter: ColorFilter.mode(Colors.white,BlendMode.srcIn),), title: 'Notifecations'),SizedBox(height: 37,),
                      DrawerItem(icon: Icon(Icons.help_outline,color: Colors.white,), title: 'Help'),SizedBox(height: 37,),
                      DrawerItem(icon: Icon(Icons.info_outline,color: Colors.white,), title: 'About'),SizedBox(height: 37,),
                  SizedBox(height:96,),
 
                InkWell(
                  onTap: () {
                  Get.toNamed(AppRoutes.login);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Row(
                      children:   [
                        SvgPicture.asset(AssetsData.logOut,colorFilter: ColorFilter.mode(Colors.white,BlendMode.srcIn),),
                        SizedBox(width: 15),
                        Text(
                          'LOG OUT',
                          style: AppTextStyle.title.copyWith(color: Colors.white,fontSize: 14)
                        ),
                      ],
                    ),
                  ),
                ),  ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

 