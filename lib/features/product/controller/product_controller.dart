import 'package:get/get.dart';
import 'package:mobi_kio/features/product/models/food_model.dart';
import 'package:mobi_kio/features/cart/controller/cart_controller.dart';
import 'package:mobi_kio/services/mock/mock_data.dart';

class ProductController extends GetxController {
  final isLoading = false.obs;
  final food = Rx<FoodModel?>(null);
  final quantity = 1.obs;

  Future<void> fetchFoodById(String foodId) async {
    isLoading(true);
    try {
      final fetchedFood = await MockData.fetchFoodById(foodId);
      if (fetchedFood != null) {
        food.value = fetchedFood;
        quantity.value = 1;
      }
    } catch (e) {
      print('Error fetching food: $e');
    } finally {
      isLoading(false);
    }
  }

  void incrementQuantity() {
    quantity.value++;
  }

  void decrementQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }

  void setQuantity(int value) {
    if (value > 0) {
      quantity.value = value;
    }
  }

  double get totalPrice {
    if (food.value == null) return 0;
    final price = food.value!.discountedPrice ?? food.value!.price;
    return price * quantity.value;
  }

  void addToCart() {
    if (food.value != null) {
      final cartController = Get.find<CartController>();
      cartController.addItem(food.value!, quantity.value);
      Get.snackbar('Success', 'Added to cart!', snackPosition: SnackPosition.BOTTOM);
      Future.delayed(const Duration(milliseconds: 500), () {
        Get.back();
      });
    }
  }
}
