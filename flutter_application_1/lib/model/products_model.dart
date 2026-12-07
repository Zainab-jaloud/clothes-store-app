
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/model/catergories_model.dart';

class ProductModel {
  final String id;
  final String title;
  final String description;
  final double price;
  final CategoryModel category;
  final String image;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.image,
  });

  factory ProductModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    final categoryData = data['category'];

    return ProductModel(
      id: doc.id,
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      category: CategoryModel.fromMap(
        categoryData is Map
            ? Map<String, dynamic>.from(categoryData)
            : <String, dynamic>{},
      ),
      image: data['image'] as String? ?? '',
    );
  }
}
