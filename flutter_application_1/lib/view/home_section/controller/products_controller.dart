
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/core/classes/status_class.dart';
import 'package:flutter_application_1/core/services/products_service/products_service.dart';
import 'package:flutter_application_1/model/catergories_model.dart';
import 'package:flutter_application_1/model/products_model.dart';
import 'package:get/get.dart';

class ProductsController extends GetxController {
  final ProductsService _service = ProductsService();
   
  // Products
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxList<ProductModel> allProducts = <ProductModel>[].obs;

  // Categories
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;

  // Search and category filter
  final RxString searchQuery = ''.obs;
  final RxnInt selectedCategoryId = RxnInt();

  // Status
  final Rx<StatusClass> status = StatusClass.isLoading.obs;

  @override
  void onInit() {
    super.onInit();
     loadData();
  }

  // Get products from Firestore
  Future<void> getProducts() async {
    status.value = StatusClass.isLoading;

    try {
      final productList = await _service.getProducts();

      allProducts.assignAll(productList);
      _applyFilters();

      status.value = productList.isEmpty
          ? StatusClass.noData
          : StatusClass.success;
    } catch (e) {
      status.value = StatusClass.anotherError;
      print('Get products error: $e');
    }
  }

  // Get categories from Firestore
  Future<void> getCategories() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('categories')
          .get();

      final categoryList = snapshot.docs.map((doc) {
        final data = doc.data();

        DateTime readDate(dynamic value) {
          if (value is Timestamp) return value.toDate();
          if (value is String) {
            return DateTime.tryParse(value) ?? DateTime.now();
          }
          return DateTime.now();
        }

        return CategoryModel(
          id: (data['id'] as num?)?.toInt() ??
              int.tryParse(doc.id) ??
              0,
          name: data['name'] as String? ?? '',
        );
      }).toList();

      categories.assignAll(categoryList);
    } catch (e) {
      print('Get categories error: $e');
    }
  }

  // Search products
  void searchProducts(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  // Filter products by category
  void filterByCategory(int? categoryId) {
    selectedCategoryId.value = categoryId;
    _applyFilters();
  }

  void _applyFilters() {
    var result = allProducts.toList();

    final categoryId = selectedCategoryId.value;

    if (categoryId != null) {
      result = result
          .where((product) => product.category.id == categoryId)
          .toList();
    }

    final query = searchQuery.value.trim().toLowerCase();

    if (query.isNotEmpty) {
      result = result
          .where(
            (product) =>
                product.title.toLowerCase().contains(query),
          )
          .toList();
    }

    products.assignAll(result);
  }

  // Add product to Firestore
  Future<void> addProduct({
    required String title,
    required double price,
    required String description,
    required int categoryId,
    required List<String> images,
  }) async {
    try {
      final image = images.isNotEmpty ? images.first : '';

      await _service.addProduct(
        title: title,
        price: price,
        description: description,
        categoryId: categoryId,
        image: image,
      );

      await getProducts();
    } catch (e) {
      status.value = StatusClass.anotherError;
      print('Add product error: $e');
    }
  }

  // Delete product using its Firestore document ID
  Future<void> deleteProduct(String documentId) async {
    try {
      await _service.deleteProduct(documentId);
      await getProducts();
    } catch (e) {
      print('Delete product error: $e');
    }
  }

  // Update product in Firestore
  Future<void> updateProduct({
    required String documentId,
    required String title,
    required double price,
    required String description,
    required int categoryId,
    required String image,
  }) async {
    try {
      await _service.updateProduct(
        documentId: documentId,
        title: title,
        price: price,
        description: description,
        categoryId: categoryId,
        image: image,
      );

      await getProducts();
    } catch (e) {
      print('Update product error: $e');
    }
  }
  Future<void> loadData() async {
  await Future.wait([
    getCategories(),
    getProducts(),
  ]);
}
}
