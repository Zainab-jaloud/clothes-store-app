
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/model/products_model.dart';

class ProductsService {
  final CollectionReference<Map<String, dynamic>> _products =
      FirebaseFirestore.instance.collection('products');

  Future<List<ProductModel>> getProducts() async {
    final snapshot = await _products.get();

    return snapshot.docs
        .map(ProductModel.fromFirestore)
        .toList();
  }

  Future<void> addProduct({
    required String title,
    required double price,
    required String description,
    required int categoryId,
    required String image,
  }) async {
    await _products.add({
      'title': title,
      'description': description,
      'price': price,
      'category': categoryId,
      'image': image,
    });
  }

  Future<void> deleteProduct(String documentId) async {
    await _products.doc(documentId).delete();
  }

  Future<void> updateProduct({
    required String documentId,
    required String title,
    required double price,
    required String description,
    required int categoryId,
    required String image,
  }) async {
    await _products.doc(documentId).update({
      'title': title,
      'description': description,
      'price': price,
      'category': categoryId,
      'image': image,
    });
  }
}
