import 'package:flutter_application_1/model/products_model.dart';
import 'package:get/get.dart';

class FavoriteController extends GetxController {
  final favorites = <ProductModel>[].obs;

  void toggle(ProductModel product) {
    if (favorites.any((e) => e.id == product.id)) {
      favorites.removeWhere((e) => e.id == product.id);
    } else {
      favorites.add(product);
    }
  }

  bool isFavorite(ProductModel product) {
    return favorites.any((e) => e.id == product.id);
  }
}