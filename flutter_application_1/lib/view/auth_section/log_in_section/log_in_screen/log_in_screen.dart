import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/core/helpful_function/auth_save_data.dart';
import 'package:flutter_application_1/core/helpful_function/validators.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/view/auth_section/log_in_section/log_in_controller/log_in_controller.dart';
import 'package:flutter_application_1/view/auth_section/widget/custom_check_box.dart';
import 'package:flutter_application_1/view/auth_section/widget/log_in_welcom_widget.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:flutter_application_1/widget/app_text_form_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});
  @override
  State<LogInScreen> createState() => _LogInScreenState();
}
class _LogInScreenState extends State<LogInScreen> {
 final LoginController controller = Get.find<LoginController>();
  @override
  void initState() {
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return
    Obx(
  () => ModalProgressHUD(
    inAsyncCall: controller.isLoading.value,
    child: Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LogInWelcomWidget(
              title: 'Welcome Back!',
              description:
                  "Yay! You're back! Thanks for shopping with us.\n We have excited deals and promotions going\n on, grab your pick now!",
              pageName: 'LOG IN',
              size: 0.58,
            ),
            //SizedBox(height: 40,),
            Padding(
              padding: EdgeInsetsGeometry.all(40),
              child: Form(key: controller.loginFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text('Email address',style:AppTextStyle.title.copyWith(fontSize: 14),),
                    AuthTextField(
                    validator: (value)=>Validators.email(value),
                      controller: controller.emailController,
                      labelText: 'Email address',
                      hintText: 'Enter you email',
                      icon:AssetsData.email,
                    ),
                    SizedBox(height: 28.h),
                    AuthTextField(
                      validator:(value)=>Validators.password(value),
                      controller: controller.passwordController,
                      labelText: 'Password',
                      hintText: 'Enter you password',
                      icon:AssetsData.lock,
                    ),
                    SizedBox(height: 30.h),
                    Row(
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CustomCheckbox(
                            wid: 20,
                            hei: 20,
                            rad: 3,
                            iconSize: 15,
                            value:controller.rememberMe.value,
                              onChanged: (newValue) {
                               controller.rememberMe.value = newValue;
                                    },
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Text(
                            "Remember me",
                            style: AppTextStyle.description.copyWith(
                              fontSize: 12,
                              color: AppColors.grey1Color,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () {},
                          child: Text(
                            "Forgot password ?",
                            style: AppTextStyle.description.copyWith(
                              fontSize: 12,
                              color: AppColors.primaryColors,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25.h),
                    AppButton(title: 'LOG IN', ontap:controller.login, icon: false),
                    SizedBox(height: 20.h),
                
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Not registered yet?',
                          style: AppTextStyle.description.copyWith(
                            fontSize: 12,
                            color: AppColors.categoryColor,
                          ),
                        ),
                        InkWell(
                          onTap: () {Get.toNamed(AppRoutes.register);},
                          child: Text(
                            'Create an Account',
                            style: AppTextStyle.description.copyWith(
                              fontSize: 12,
                              color: AppColors.primaryColors,),),),],),],),
              ),),],),),)));}}
