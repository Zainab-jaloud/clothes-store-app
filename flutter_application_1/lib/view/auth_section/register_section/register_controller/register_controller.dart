
import 'dart:typed_data';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helpful_function/auth_save_data.dart';
import 'package:flutter_application_1/core/helpful_function/check_internet.dart';
import 'package:flutter_application_1/core/helpful_function/validators.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/core/services/local_db/local_data_base_phandler.dart';
import 'package:flutter_application_1/view/auth_section/register_section/model/user_model.dart';
import 'package:flutter_application_1/view/auth_section/services/auth_service/auth_service.dart';
import 'package:flutter_application_1/view/auth_section/services/auth_service/secure_storage_service.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class SignupController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final useNameController = TextEditingController();
  final commercialNameController = TextEditingController();
  final commercialAccountController = TextEditingController();
  final Rxn<XFile> storeLicenseImage = Rxn<XFile>();
  final RxBool isLoading = false.obs;
  final LocalDataBaseHandler _databaseHandler =
    LocalDataBaseHandler();
  final signupFormKey = GlobalKey<FormState>();
 Future<void> signup() async {
  final form = signupFormKey.currentState;

  if (form == null) {
    Get.snackbar('Error', 'Registration form is not connected.');
    return;
  }

  if (!form.validate()) return;

  final licenseError = Validators.storeLicenseValidator(
    storeLicenseImage.value,
  );

  if (licenseError != null) {
    Get.snackbar('Validation Error', licenseError);
    return;
  }

  try {
    isLoading.value = true;

    final bool isOnline = await checkInternet();

    if (isOnline) {
      await UsersService.instance.createAccount(
        name: useNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      await AuthStorage.saveUser(
        username: useNameController.text.trim(),
        email: emailController.text.trim(),
      );

      Get.snackbar(
        'Success',
        'Account created successfully!',
      );

      Get.offAllNamed(AppRoutes.home);
    } else {
  await saveSignupOffline();

  // Check locally saved users
final localDataBaseHandler = LocalDataBaseHandler();

final db = await localDataBaseHandler.initDataBase();

final users = await localDataBaseHandler.getUsers(db:db);

  for (var user in users) {
    debugPrint('Username: ${user.username}');
    debugPrint('Email: ${user.email}');
    debugPrint('Commercial Name: ${user.commercialName}');
    debugPrint('Sync Status: ${user.syncStatus}');
  }
    Get.snackbar(
    'Success',
    'Account saved locally. It will be synced when internet is available.',
  );

 

}
  } on FirebaseAuthException catch (e) {
    debugPrint('FIREBASE AUTH CODE: ${e.code}');
    debugPrint('FIREBASE AUTH MESSAGE: ${e.message}');

    Get.snackbar(
      'Firebase Error: ${e.code}',
      e.message ?? 'Account creation failed.',
      duration: const Duration(seconds: 8),
    );
  } catch (e, stackTrace) {
    debugPrint('SIGNUP ERROR: $e');
    debugPrint('SIGNUP STACK TRACE: $stackTrace');

    Get.snackbar(
      'Sign Up Error',
      e.toString(),
      duration: const Duration(seconds: 8),
    );
  } finally {
    isLoading.value = false;
  }
}
///////////////////////////////////////////////////////

Future<void> saveSignupOffline() async {
  try {
    final image = storeLicenseImage.value;

    if (image == null) {
      Get.snackbar('Error', 'Please select store license');
      return;
    }

    final db = await _databaseHandler.initDataBase();

    final user = UserModel(
      id: 1,
      username: useNameController.text.trim(),
      email: emailController.text.trim(),
      commercialName: commercialNameController.text.trim(),
      commercialAccount: commercialAccountController.text.trim(),
      storeLicense: await image.readAsBytes(),
      syncStatus: 'pending',
    );

    await _databaseHandler.addUser(
      db: db,
      user: user,
    );

    Get.snackbar(
      'Success',
      'Registration saved locally',
    );
  } catch (e) {
    debugPrint('OFFLINE SAVE ERROR: $e');
    Get.snackbar('Error', 'Could not save registration');
  }
}
//////////////////////////////////////////////////////////////////
Future<void> pickStoreLicense(ImageSource source) async {
  try {
    final XFile? pickedImage = await ImagePicker().pickImage(
      source: source,
      imageQuality: 80,
    );

    if (pickedImage == null) return;

    // Convert image to bytes
    final Uint8List imageBytes = await pickedImage.readAsBytes();

    // Open database
    final db = await _databaseHandler.initDataBase();

    // Save image locally
    await _databaseHandler.saveImage(
      db: db,
      image: imageBytes,
    );

    // Update UI
    storeLicenseImage.value = pickedImage;

    Get.snackbar(
      'Success',
      'License image saved locally',
    );
  } catch (e) {
    debugPrint('IMAGE SAVE ERROR: $e');

    Get.snackbar(
      'Error',
      'Failed to save license image',
    );
  }
}

void removeStoreLicense() {
  storeLicenseImage.value = null;
}

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    useNameController.dispose();
    commercialNameController.dispose();
    commercialAccountController.dispose();
    super.onClose();
  }
}
