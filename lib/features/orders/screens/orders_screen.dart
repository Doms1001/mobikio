import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/features/orders/controller/orders_controller.dart';
import 'package:mobi_kio/core/theme/app_colors.dart';
import 'package:mobi_kio/core/theme/app_text_styles.dart';
import 'package:mobi_kio/core/theme/app_theme.dart';
import 'package:mobi_kio/core/utils/app_utils.dart';
import 'package:mobi_kio/widgets/lists/app_lists.dart';
import 'package:mobi_kio/widgets/loaders/app_loaders.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  late OrdersController _ordersController;

  @override
  void initState() {
    super.initState();
    _ordersController = Get.put(OrdersController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Orders'),
        elevation: 0,
        backgroundColor: AppColors.white,
      ),
      body: Obx(
        () => _ordersController.isLoading.value
            ? const FullScreenLoader(message: 'Loading orders...')
            : _ordersController.orders.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 80,
                          color: AppColors.grey.withOpacity(0.5),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No orders yet',
                          style: AppTextStyles.heading2,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Order some food to see it here',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(AppTheme.spacing16),
                    itemCount: _ordersController.orders.length,
                    itemBuilder: (context, index) {
                      final order = _ordersController.orders[index];
                      return GestureDetector(
                        onTap: () {
                          // Show order details in a dialog or bottom sheet
                        },
                        child: OrderListTile(
                          orderId: order.id.replaceFirst('order_', ''),
                          date: AppUtils.formatDateTime(order.createdAt),
                          status: order.statusText,
                          total: AppUtils.formatPrice(order.totalAmount),
                          itemCount: order.items.length,
                          onTap: () {
                            // Navigate to order details or show modal
                            _showOrderDetails(order);
                          },
                        ),
                      );
                    },
                  ),
      ),
    );
  }

  void _showOrderDetails(dynamic order) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppTheme.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Order Details',
              style: AppTextStyles.heading2,
            ),
            const SizedBox(height: AppTheme.spacing16),
            Text(
              'Order ID: ${order.id}',
              style: AppTextStyles.bodyMedium,
            ),
            Text(
              'Status: ${order.statusText}',
              style: AppTextStyles.bodyMedium,
            ),
            Text(
              'Total: ${AppUtils.formatPrice(order.totalAmount)}',
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
