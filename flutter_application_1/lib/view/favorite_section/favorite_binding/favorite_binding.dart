
import 'package:get/get.dart';

import 'package:flutter_application_1/view/favorite_section/favorite_controller/favorite_controller.dart';

class FavoriteBinding extends Bindings {
  @override
  void dependencies() {
 
 
    Get.lazyPut<FavoriteController>(
      () => FavoriteController(),
    );
  }
}
