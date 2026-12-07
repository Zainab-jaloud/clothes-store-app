
import 'package:flutter_application_1/view/home_section/controller/products_controller.dart';

final ProductsController controller = ProductsController();
String getErrorMessage() {
  switch (controller.status.value.type) {
    case "noInternet":
      return "No internet connection";
    case "error":
      return "Server error. Please try again later.";
    case "noData":
      return "No products available";
    case "anotherError":
      return controller.status.value.message ?? "Something went wrong";
    default:
      return "Something went wrong";}}