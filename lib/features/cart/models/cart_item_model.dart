import 'package:mobi_kio/features/product/models/food_model.dart';

class CartItemModel {
  final String id;
  final FoodModel food;
  final int quantity;
  final List<String> specialInstructions;

  CartItemModel({
    required this.id,
    required this.food,
    required this.quantity,
    this.specialInstructions = const [],
  });

  double get itemTotal => food.price * quantity;

  double get discountedTotal {
    final price = food.discountedPrice ?? food.price;
    return price * quantity;
  }

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] ?? '',
      food: FoodModel.fromJson(json['food']),
      quantity: json['quantity'] ?? 1,
      specialInstructions: List<String>.from(json['specialInstructions'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'food': food.toJson(),
      'quantity': quantity,
      'specialInstructions': specialInstructions,
    };
  }

  CartItemModel copyWith({
    String? id,
    FoodModel? food,
    int? quantity,
    List<String>? specialInstructions,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      food: food ?? this.food,
      quantity: quantity ?? this.quantity,
      specialInstructions: specialInstructions ?? this.specialInstructions,
    );
  }
}
