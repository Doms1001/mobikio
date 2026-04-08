import 'package:get/get.dart';
import 'package:mobi_kio/features/checkout/models/checkout_model.dart';
import 'package:mobi_kio/features/orders/models/order_model.dart';
import 'package:mobi_kio/features/cart/controller/cart_controller.dart';
import 'package:mobi_kio/services/mock/mock_data.dart';
import 'package:mobi_kio/core/routes/app_routes.dart';

class CheckoutController extends GetxController {
  final isLoading = false.obs;
  final checkout = Rx<CheckoutModel?>(null);
  final selectedPaymentMethod = 'Credit Card'.obs;
  final deliveryAddress = ''.obs;
  final specialInstructions = ''.obs;

  final paymentMethods = [
    'Credit Card',
    'Debit Card',
    'Digital Wallet',
    'Cash on Delivery'
  ];

  @override
  void onInit() {
    super.onInit();
    initializeCheckout();
  }

  void initializeCheckout() {
    final cartController = Get.find<CartController>();

    final checkoutModel = CheckoutModel(
      items: cartController.items,
      subtotal: cartController.subtotal,
      tax: cartController.tax,
      deliveryFee: cartController.deliveryFee,
      totalAmount: cartController.total,
      deliveryAddress: deliveryAddress.value,
      paymentMethod: selectedPaymentMethod.value,
      specialInstructions: specialInstructions.value,
    );

    checkout.value = checkoutModel;
  }

  void selectPaymentMethod(String method) {
    selectedPaymentMethod.value = method;
    updateCheckout();
  }

  void updateDeliveryAddress(String address) {
    deliveryAddress.value = address;
    updateCheckout();
  }

  void updateSpecialInstructions(String instructions) {
    specialInstructions.value = instructions;
    updateCheckout();
  }

  void updateCheckout() {
    if (checkout.value != null) {
      checkout.value = checkout.value!.copyWith(
        deliveryAddress: deliveryAddress.value,
        paymentMethod: selectedPaymentMethod.value,
        specialInstructions: specialInstructions.value,
      );
    }
  }

  Future<void> placeOrder() async {
    if (deliveryAddress.value.isEmpty) {
      Get.snackbar('Error', 'Please enter delivery address',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading(true);
    try {
      final cartController = Get.find<CartController>();

      // Create order from checkout
      final order = OrderModel(
        id: 'order_${DateTime.now().millisecondsSinceEpoch}',
        userId: 'user_1',
        items: checkout.value!.items,
        subtotal: checkout.value!.subtotal,
        tax: checkout.value!.tax,
        deliveryFee: checkout.value!.deliveryFee,
        totalAmount: checkout.value!.totalAmount,
        status: OrderStatus.pending,
        createdAt: DateTime.now(),
        estimatedDeliveryTime: DateTime.now().add(const Duration(minutes: 45)),
        paymentMethod: selectedPaymentMethod.value,
        deliveryAddress: deliveryAddress.value,
        specialInstructions: specialInstructions.value,
      );

      await MockData.placeOrder(order);
      cartController.clearCart();

      Get.offAllNamed(AppRoutes.mainTabView);
      Get.snackbar('Success', 'Order placed successfully!',
          snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('Error', 'Failed to place order: $e',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }
}
