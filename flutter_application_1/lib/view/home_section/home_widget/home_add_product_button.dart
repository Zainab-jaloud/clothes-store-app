// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/home_section/controller/products_controller.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_links.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddProductButton extends StatefulWidget {
  const AddProductButton({
    super.key,
    required this.controller,
  });

  final ProductsController controller;

  @override
  State<AddProductButton> createState() => _AddProductButtonState();
}

class _AddProductButtonState extends State<AddProductButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _showAddProductDialog(context);
      },
      child: Container(
        width: 50.w,
        height: 60.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(150.r),
          color: const Color(0xFF6342E8),
        ),
        child: const Center(
          child: Icon(
            Icons.add,
            size: 30,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  void _showAddProductDialog(BuildContext context) {
    final titleController = TextEditingController();
    final priceController = TextEditingController();
    final descriptionController = TextEditingController();
    final categoryController = TextEditingController();
     

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Add Product"),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: "Title",
                  ),
                ),

                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Price",
                  ),
                ),

                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: "Description",
                  ),
                ),

                TextField(
                  controller: categoryController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Category",
                  ),
                ),

               
              ],
            ),
          ),

          actions: [
            GestureDetector(
              onTap: () {
                Navigator.pop(dialogContext);
              },
              child: Container(
                width: 80.w,
                height: 45.h,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: const Center(
                  child: Text(
                    "Cancel",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            GestureDetector(
              onTap: () async {
                final title = titleController.text.trim();
                final description =
                    descriptionController.text.trim();
               

                final price =
                    double.tryParse(priceController.text.trim());
final categoryId =
    int.tryParse(categoryController.text.trim());
                if (title.isEmpty) {
                  _showError("Please enter title");
                  return;
                }

                if (price == null) {
                  _showError("Please enter a valid price");
                  return;
                }

                if (description.isEmpty) {
                  _showError("Please enter description");
                  return;
                }

     if (categoryId == null) {
  _showError("Please enter a valid category ID");
  return;
}

                await widget.controller.addProduct(
                  title: title,
                  price: price,
                  description: description,
                  categoryId:categoryId,
                  images: [
   AppLinks.image1,
  ],
                );

             
                if (widget.controller.status.value.type == "success") {
                  Navigator.pop(dialogContext);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Product added successfully",
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        widget.controller.status.value.message ??
                            "Failed to add product",
                      ),
                    ),
                  );
                }
              },
              child: Container(
                width: 110.w,
                height: 45.h,
                decoration: BoxDecoration(
                  color:AppColors.primaryColors,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: const Center(
                  child: Text(
                    "Add Product",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }
}