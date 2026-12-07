import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/auth_section/register_section/register_controller/register_controller.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

Widget storeLicenseUpload(SignupController controller) {
  return Obx(() {
    final image = controller.storeLicenseImage.value;

    return InkWell(
      onTap: () {
        Get.bottomSheet(
          SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: const Text('Camera'),
                  onTap: () {
                    Get.back();
                    controller.pickStoreLicense(
                      ImageSource.camera,
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: const Text('Gallery'),
                  onTap: () {
                    Get.back();
                    controller.pickStoreLicense(
                      ImageSource.gallery,
                    );
                  },
                ),
              ],
            ),
          ),
          backgroundColor: Colors.white,
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: image == null
            ? const Row(
                children: [
                  Icon(Icons.camera_alt_outlined),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Upload License Image',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('Tap to select an image'),
                      ],
                    ),
                  ),
                  Icon(Icons.add),
                ],
              )
            : Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      File(image.path),
                      width: 65,
                      height: 65,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('License uploaded successfully'),
                  ),
                  IconButton(
                    onPressed: controller.removeStoreLicense,
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
      ),
    );
  });
}