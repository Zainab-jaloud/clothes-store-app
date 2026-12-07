import 'package:get/get.dart';

class DetailsController extends GetxController {
  final quantity = 1.obs;
  final selectedSize = 'S'.obs;
  final isFavorite = false.obs;

  final List<String> sizes = [
    'S',
    'M',
    'L',
    'XL',
    'XXL',
  ];

  void increaseQuantity() {
    quantity.value++;
  }

  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }

  void selectSize(String size) {
    selectedSize.value = size;
  }

  void toggleFavorite() {
    isFavorite.value = !isFavorite.value;
  }
}