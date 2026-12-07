import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/home_section/controller/products_controller.dart';
import 'package:flutter_application_1/model/products_model.dart';
import 'package:flutter_application_1/view/home_section/home_widget/product_card.dart';
import 'package:get/get.dart';
class ProductsSection extends StatelessWidget {
  const ProductsSection({
    super.key,
    required this.controller, required List<ProductModel> products,
  });

  final ProductsController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.status.value.type == "isLoading") {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(30),
            child: CircularProgressIndicator(),
          ),
        );
      }

      if (controller.status.value.type == "success") {
        final products = controller.products;

        if (products.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(30),
              child: Text('No products found'),
            ),
          );
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 10,
            mainAxisExtent: 300,
          ),
          itemBuilder: (context, index) {
            final product = products[index];

            return ProductCard(
              product: product,
              onDelete: () async {
                await controller.deleteProduct(product.id);
              },
            );
          },
        );
      }

      return const SizedBox.shrink();
    });
  }
}