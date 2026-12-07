import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/view/notifications_section/notifications_controller/notifications_controller.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';


class NotificationsScreen extends StatelessWidget {
   const NotificationsScreen({super.key,});
 
 
  @override
  Widget build(BuildContext context) {
   final controller = Get.find<NotificationController>();
      
    return Scaffold(
      appBar: AppBar(
         leading: InkWell(onTap: () {
          Get.back();
        },child: Icon(Icons.arrow_back)),
      title: Text('Notifications',style: AppTextStyle.title.copyWith(fontSize: 17,color: AppColors.titleColor),),
      centerTitle: true,
      ),
      body:Obx(() {
          final messages = controller.notifications;
         return   messages.isEmpty
          ? const Center(
              child: Text('No Notifications'),
            ): 
         Padding(
           padding: EdgeInsets.symmetric(vertical: 30,horizontal: 18),
           child:  ListView.separated
           (
          padding: const EdgeInsets.symmetric(
          vertical: 30,
          horizontal: 18,),
                   itemCount: messages.length,
                   itemBuilder: (context, index) {
          final notification = messages[index];
          return ListTile(tileColor: AppColors.hintColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),),
            title: Text(notification.title),
            subtitle: Text(notification.body),
          );
                   }, separatorBuilder: (BuildContext context, int index) {  return const SizedBox(height: 12); },
           )
         );
}),
);
  }
}