 
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/model/products_model.dart';
import 'package:flutter_application_1/view/auth_section/log_in_screen/log_in_screen/log_in_screen.dart';
import 'package:flutter_application_1/view/auth_section/log_in_section/log_in_controller/log_in_controller.dart';
import 'package:flutter_application_1/view/auth_section/register_section/register_controller/register_controller.dart';
import 'package:flutter_application_1/view/auth_section/register_section/register_screen/register_screen.dart';
import 'package:flutter_application_1/view/credit_card_section/credit_card_screen/congrats_screen.dart';
import 'package:flutter_application_1/view/credit_card_section/credit_card_screen/credit_card_screen.dart';
import 'package:flutter_application_1/view/credit_card_section/credit_card_screen/error_screen.dart';
import 'package:flutter_application_1/view/details_section/details_binding/details_binding.dart';
import 'package:flutter_application_1/view/details_section/details_screen/details_screen.dart';
import 'package:flutter_application_1/view/favorite_section/favorite_binding/favorite_binding.dart';
import 'package:flutter_application_1/view/favorite_section/favorite_screen/favorite_screen.dart';
import 'package:flutter_application_1/view/home_section/home_binding/home_binding.dart';
import 'package:flutter_application_1/view/home_section/home_screen/home_screen.dart';
import 'package:flutter_application_1/view/my_cart_section/my_cart_screen/my_cart_screen.dart';
import 'package:flutter_application_1/view/notifications_section/notifications_controller/notifications_controller.dart';
import 'package:flutter_application_1/view/notifications_section/notifications_screen/notifications_screen.dart';
import 'package:flutter_application_1/view/onboarding_section/onboarding_screen/onboarding_screen.dart';
import 'package:flutter_application_1/view/search_section/search_screen/search_screen.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
class AppPages {
  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnBoardingScreen(),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => const LogInScreen(),
      binding: BindingsBuilder((){Get.put(LoginController());})
    ),

    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterScreen(),
      binding: BindingsBuilder((){Get.put(SignupController());})
    ),

    GetPage(
      name: AppRoutes.home,
      binding:HomeBinding(),
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: AppRoutes.notifications,
      binding: BindingsBuilder((){Get.put(NotificationController());}),
      page: () => const NotificationsScreen(),
    ),


    GetPage(
      name: AppRoutes.congrats,
      page: () => const CongratsScreen(),
    ),

    GetPage(
      name: AppRoutes.error,
      page: () => const ErrorScreen(),
    ),

GetPage(
  name: AppRoutes.favorite,
  page: () => const FavoriteScreen(),
  binding: FavoriteBinding()
),

GetPage(
  name: AppRoutes.myCart,
  page: () => const MyCartScreen(),
 
),

GetPage(
  name: AppRoutes.search,
  page: () => const SearchScreen(),
),

GetPage(
  name: AppRoutes.addCard,
  page: () => const  AddCard(),
), 

GetPage(
  name: AppRoutes.details,
  page: () {
    final product = Get.arguments as ProductModel;

    return DetailsScreen(
      product: product,
    );
  },
  binding: DetailsBinding()
),
  ];
}
// inital bindings