 import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/router/app_pages.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/binding/initialize_bindings.dart';
import 'package:flutter_application_1/view/auth_section/services/auth_service/auth_initialization.dart';
import 'package:flutter_application_1/core/services/notifications_services/fcm_token_manager.dart';
import 'package:flutter_application_1/core/services/notifications_services/notification_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
 
 
void main() async{
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
 InitializeBindings().dependencies();
Get.find<NotificationService>().initialize(
  onToken: (token) {
    compareToken(generatedFcmToken: token);
  },
);
 final initialRoute = await AuthInitialization.getInitialRoute();

  runApp(MyApp(initialRoute: initialRoute));
}
class MyApp extends StatefulWidget {
   final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
     builder: (context, child) {
        return GetMaterialApp(debugShowCheckedModeBanner: false,
      //  initialBinding: InitializeBindings(),
      initialRoute: widget.initialRoute,
       getPages:AppPages.pages,
    );});
  }
}
