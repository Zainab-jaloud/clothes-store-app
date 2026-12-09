import 'package:flutter_application_1/controllers/price_data_controller.dart';
import 'package:flutter_application_1/controllers/root_detection_controller.dart';
import 'package:flutter_application_1/core/helpful_function/auth_save_data.dart';
import 'package:flutter_application_1/core/services/notifications_services/notification_service.dart';
import 'package:flutter_application_1/view/my_cart_section/my_cart_controller/my_cart_controller.dart';
import 'package:flutter_application_1/view/notifications_section/notifications_controller/notifications_controller.dart';
import 'package:get/get.dart';
 
 
class InitializeBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthStorage());
    Get.put(NotificationService(), permanent: true);
 
    // Get.put(Crud())
Get.put<CartController>(
  CartController(),
  permanent: true,
);
Get.put<NotificationController>(
  NotificationController(),
  permanent: true,
);
Get.lazyPut<PriceDataController>(
  () => PriceDataController(),
);
  }
}

 