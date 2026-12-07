import 'package:flutter_application_1/model/products_model.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final cart = <ProductModel>[].obs;

  void toggle(ProductModel product) {
    if (cart.any((e) => e.id == product.id)) {
      cart.removeWhere((e) => e.id == product.id);
    } else {
      cart.add(product);
    }
  }

  bool isInCart(ProductModel product) {
    return cart.any((e) => e.id == product.id);
  }

  void addAll(List<ProductModel> products) {
    for (final product in products) {
      if (!cart.any((e) => e.id == product.id)) {
        cart.add(product);
      }
    }
  }
}