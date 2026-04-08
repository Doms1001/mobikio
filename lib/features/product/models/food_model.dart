class FoodModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? discountedPrice;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;
  final int preparationTime; // in minutes
  final bool isAvailable;
  final List<String> ingredients;
  final String allergyInfo;
  final int calories;

  FoodModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discountedPrice,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.preparationTime,
    required this.isAvailable,
    required this.ingredients,
    required this.allergyInfo,
    required this.calories,
  });

  // For future API integration
  factory FoodModel.fromJson(Map<String, dynamic> json) {
    return FoodModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      discountedPrice: json['discountedPrice']?.toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      category: json['category'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      preparationTime: json['preparationTime'] ?? 20,
      isAvailable: json['isAvailable'] ?? true,
      ingredients: List<String>.from(json['ingredients'] ?? []),
      allergyInfo: json['allergyInfo'] ?? 'No known allergens',
      calories: json['calories'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'discountedPrice': discountedPrice,
      'imageUrl': imageUrl,
      'category': category,
      'rating': rating,
      'reviewCount': reviewCount,
      'preparationTime': preparationTime,
      'isAvailable': isAvailable,
      'ingredients': ingredients,
      'allergyInfo': allergyInfo,
      'calories': calories,
    };
  }

  FoodModel copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    double? discountedPrice,
    String? imageUrl,
    String? category,
    double? rating,
    int? reviewCount,
    int? preparationTime,
    bool? isAvailable,
    List<String>? ingredients,
    String? allergyInfo,
    int? calories,
  }) {
    return FoodModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      preparationTime: preparationTime ?? this.preparationTime,
      isAvailable: isAvailable ?? this.isAvailable,
      ingredients: ingredients ?? this.ingredients,
      allergyInfo: allergyInfo ?? this.allergyInfo,
      calories: calories ?? this.calories,
    );
  }
}
