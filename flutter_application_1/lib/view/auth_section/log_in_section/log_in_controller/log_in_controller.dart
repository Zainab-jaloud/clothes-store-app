
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helpful_function/auth_save_data.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/core/services/notifications_services/notification_service.dart';
import 'package:flutter_application_1/view/auth_section/services/auth_service/auth_service.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final RxBool isLoading = false.obs;
  final loginFormKey = GlobalKey<FormState>();

  final rememberMe = false.obs;

  Key? get signupFormKey => null;

  void changeRememberMe(bool value) {
    rememberMe.value = value;
  }

  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) {
      return;
    }

    try { isLoading.value = true;
      await UsersService.instance.signIn(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
       await AuthStorage.saveRememberMe(rememberMe.value);
      await Get.find<NotificationService>().sendNotification(
        title: 'Welcome',
        body: 'Sign In Completed',
      );
      Get.offAllNamed(AppRoutes.home);
      Get.snackbar(
        'Success',
        'Log in successful!',
      );

      Get.offAllNamed(AppRoutes.home);

    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        'Login Error',
        e.code == 'invalid-credential'
            ? 'Email or password is incorrect.'
            : e.message ?? 'Login failed. Please try again.',
      );

    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong. Please try again.',
      );
    }
    finally {
    isLoading.value = false;
  }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
