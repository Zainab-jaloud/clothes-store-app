
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/core/helpful_function/auth_save_data.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';

class AuthInitialization {

  static Future<String> getInitialRoute() async {
    final rememberMe = await AuthStorage.getRememberMe();

    final currentUser = FirebaseAuth.instance.currentUser;

    if (rememberMe && currentUser != null) {
      return AppRoutes.home;
    }

    if (!rememberMe && currentUser != null) {
      await FirebaseAuth.instance.signOut();
    }

    return AppRoutes.onboarding;
  }
}
