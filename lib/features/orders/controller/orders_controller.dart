import 'package:get/get.dart';
import 'package:mobi_kio/features/orders/models/order_model.dart';
import 'package:mobi_kio/services/mock/mock_data.dart';
import 'package:mobi_kio/features/cart/controller/cart_controller.dart';

class OrdersController extends GetxController {
  final isLoading = false.obs;
  final orders = <OrderModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserOrders();
  }

  Future<void> fetchUserOrders() async {
    isLoading(true);
    try {
      final fetchedOrders = await MockData.fetchUserOrders('user_1');
      orders.assignAll(fetchedOrders);
    } catch (e) {
      print('Error fetching orders: $e');
    } finally {
      isLoading(false);
    }
  }

  OrderModel? getOrderById(String orderId) {
    try {
      return orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  List<OrderModel> get activeOrders {
    return orders
        .where((order) =>
            order.status != OrderStatus.completed &&
            order.status != OrderStatus.cancelled)
        .toList();
  }

  List<OrderModel> get completedOrders {
    return orders
        .where((order) => order.status == OrderStatus.completed)
        .toList();
  }

  Future<void> reorderItems(OrderModel order) async {
    // Add items from previous order to cart
    final cartController = Get.find<CartController>();
    for (var item in order.items) {
      cartController.addItem(item.food, item.quantity);
    }

    Get.snackbar('Success', 'Items added to cart',
        snackPosition: SnackPosition.BOTTOM);
  }

  Future<void> cancelOrder(String orderId) async {
    isLoading(true);
    try {
      // Find and update order status
      final index = orders.indexWhere((order) => order.id == orderId);
      if (index != -1) {
        final order = orders[index];
        orders[index] = order.copyWith(status: OrderStatus.cancelled);
        Get.snackbar('Success', 'Order cancelled',
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to cancel order: $e',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }
}
