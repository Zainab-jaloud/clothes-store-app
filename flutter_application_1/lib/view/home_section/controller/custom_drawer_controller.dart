import 'package:flutter_application_1/view/auth_section/services/auth_service/auth_service.dart';
import 'package:get/get.dart';

class CustomDrawerController extends GetxController {
  final username = ''.obs;
  final email = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getUserData();
  }

    Future<void> getUserData() async {
    final userData = await UsersService.instance.getUserData();

    if (userData != null) {
      username.value = userData['username'] ?? '';
      email.value = userData['email'] ?? '';
    }
  }
}