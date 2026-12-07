
 class CategoryModel {
  final int id;
  final String name;
  

  CategoryModel({
    required this.id,
    required this.name,
   
  });
  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: (map['id'] as num?)?.toInt() ?? 0,
      name: map['name'] as String? ?? '' );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
     
  };
}
}