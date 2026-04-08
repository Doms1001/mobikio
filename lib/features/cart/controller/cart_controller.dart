import 'package:get/get.dart';
import 'package:mobi_kio/features/cart/models/cart_item_model.dart';
import 'package:mobi_kio/features/product/models/food_model.dart';

class CartController extends GetxController {
  final items = <CartItemModel>[].obs;
  final taxPercentage = 20.0;
  final deliveryFee = 3.00;

  void addItem(FoodModel food, int quantity, {List<String> instructions = const []}) {
    final existingItem = items.firstWhereOrNull((item) => item.food.id == food.id);

    if (existingItem != null) {
      updateItemQuantity(existingItem.id, existingItem.quantity + quantity);
    } else {
      final newItem = CartItemModel(
        id: 'cart_${DateTime.now().millisecondsSinceEpoch}',
        food: food,
        quantity: quantity,
        specialInstructions: instructions,
      );
      items.add(newItem);
    }
  }

  void removeItem(String cartItemId) {
    items.removeWhere((item) => item.id == cartItemId);
  }

  void updateItemQuantity(String cartItemId, int quantity) {
    final index = items.indexWhere((item) => item.id == cartItemId);
    if (index != -1) {
      if (quantity <= 0) {
        removeItem(cartItemId);
      } else {
        final item = items[index];
        items[index] = item.copyWith(quantity: quantity);
      }
    }
  }

  void updateSpecialInstructions(String cartItemId, List<String> instructions) {
    final index = items.indexWhere((item) => item.id == cartItemId);
    if (index != -1) {
      final item = items[index];
      items[index] = item.copyWith(specialInstructions: instructions);
    }
  }

  void clearCart() {
    items.clear();
  }

  double get subtotal {
    return items.fold(0, (sum, item) => sum + item.discountedTotal);
  }

  double get tax {
    return subtotal * taxPercentage / 100;
  }

  double get total {
    return subtotal + tax + deliveryFee;
  }

  int get itemCount {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  bool get isEmpty {
    return items.isEmpty;
  }
}
