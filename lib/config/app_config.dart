import 'package:get/get.dart';
import 'package:mobi_kio/features/home/controller/home_controller.dart';
import 'package:mobi_kio/features/product/controller/product_controller.dart';
import 'package:mobi_kio/features/cart/controller/cart_controller.dart';
import 'package:mobi_kio/features/auth/controller/auth_controller.dart';
import 'package:mobi_kio/features/checkout/controller/checkout_controller.dart';
import 'package:mobi_kio/features/orders/controller/orders_controller.dart';
import 'package:mobi_kio/features/profile/controller/profile_controller.dart';
import 'package:mobi_kio/features/navigation/controller/navigation_controller.dart';

class AppConfig {
  /// Initialize all GetX controllers and bindings
  static void setupControllers() {
    // Cart is permanent and always available
    Get.put(CartController());

    // Navigation controller
    Get.put(NavigationController());

    // Auth controller (persistent)
    Get.put(AuthController());

    // Home controller
    Get.put(HomeController());
  }

  /// This method can be called when user logs in
  static void setupLoggedInControllers() {
    try {
      Get.put(HomeController());
      Get.put(OrdersController());
      Get.put(ProfileController());
    } catch (e) {
      print('Error setting up logged in controllers: $e');
    }
  }

  /// Cleanup controllers when needed
  static void cleanupControllers() {
    try {
      Get.delete<HomeController>();
      Get.delete<OrdersController>();
      Get.delete<ProfileController>();
      Get.delete<ProductController>();
      Get.delete<CheckoutController>();
    } catch (e) {
      print('Error cleaning up controllers: $e');
    }
  }
}
