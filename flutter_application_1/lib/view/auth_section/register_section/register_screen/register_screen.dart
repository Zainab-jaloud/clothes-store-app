import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/constants/assets.dart';
import 'package:flutter_application_1/core/helpful_function/validators.dart';
import 'package:flutter_application_1/view/auth_section/register_section/register_controller/register_controller.dart';
import 'package:flutter_application_1/view/auth_section/register_section/widget/uplode_photo_widget.dart';
import 'package:flutter_application_1/view/auth_section/widget/log_in_welcom_widget.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:flutter_application_1/widget/app_text_form_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
 final controller = Get.find<SignupController>();
  @override
  Widget build(BuildContext context) {
    return Obx(
  () => ModalProgressHUD(
    inAsyncCall: controller.isLoading.value,
    child:  Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LogInWelcomWidget(
              title: 'Get’s started with Geeta.',
              description:
                  "Already have an account? Log in",
              pageName: 'REGISTER',
              size: 0.5,
            ),
            //SizedBox(height: 40,),
            Padding(
              padding: EdgeInsetsGeometry.all(40),
              child: Form(key: controller.signupFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                AuthTextField( validator: (value)=>Validators.nameValidator(value),
                 controller: controller.useNameController,
                      labelText: 'Your Name',
                      hintText: 'Your Full Name',
                      icon:AssetsData.person,
                    ),
                    SizedBox(height: 28.h),
                    AuthTextField(
                      validator:(value)=>Validators.email(value),                   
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
                //////////////////////////////////////
                      SizedBox(height: 28.h),
                    AuthTextField(
               validator:(value)=>Validators.nameValidator(value),
                      controller: controller.commercialNameController,
                      labelText: 'Commercial Name',
                      hintText: 'Enter you Commercial Name',
                      icon:AssetsData.person,
                ),
                      SizedBox(height: 28.h),
                    AuthTextField(
               validator:(value)=>Validators.email(value),
                      controller: controller.commercialAccountController,
                      labelText: 'Commercial Account',
                      hintText: 'Enter you Commercial Account',
                      icon:AssetsData.email,
                ),
                      SizedBox(height: 28.h),
                  storeLicenseUpload(controller),

                  SizedBox(height: 25.h),
                            AppButton(
                  title: 'REGISTER',
                  ontap:controller.signup,
                   icon: false,
                ),
                    SizedBox(height:17.h),
                  Center(child: Text('By  joining I agree to receive emails from Geeta.',style:AppTextStyle.detailTitle.copyWith(fontSize: 12,color: AppColors.categoryColor),))
                
                ]),
              ))])))));
  }
}