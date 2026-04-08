class CategoryModel {
  final String id;
  final String name;
  final String imageUrl;
  final int itemCount;

  CategoryModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.itemCount,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      itemCount: json['itemCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'itemCount': itemCount,
    };
  }
}
