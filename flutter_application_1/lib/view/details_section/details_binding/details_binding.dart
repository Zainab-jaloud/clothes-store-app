
import 'package:flutter_application_1/view/details_section/details_controller/detail_controller.dart';
import 'package:flutter_application_1/view/my_cart_section/my_cart_controller/my_cart_controller.dart';
import 'package:get/get.dart';
class DetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailsController>(
      () => DetailsController(),
    );

    
  }
}
