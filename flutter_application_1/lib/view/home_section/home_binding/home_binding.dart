
import 'package:flutter_application_1/view/home_section/controller/custom_drawer_controller.dart';
import 'package:get/get.dart';

import 'package:flutter_application_1/view/home_section/controller/products_controller.dart';
import 'package:flutter_application_1/view/favorite_section/favorite_controller/favorite_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductsController>(
      () => ProductsController(),
    );
    Get.lazyPut<FavoriteController>(
      () => FavoriteController(),
    );
    Get.put (CustomDrawerController());
     
  }
}
