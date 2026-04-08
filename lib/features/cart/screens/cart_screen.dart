import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/features/cart/controller/cart_controller.dart';
import 'package:mobi_kio/core/routes/app_routes.dart';
import 'package:mobi_kio/core/theme/app_colors.dart';
import 'package:mobi_kio/core/theme/app_text_styles.dart';
import 'package:mobi_kio/core/theme/app_theme.dart';
import 'package:mobi_kio/core/utils/app_utils.dart';
import 'package:mobi_kio/widgets/buttons/app_buttons.dart';
import 'package:mobi_kio/widgets/lists/app_lists.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late CartController _cartController;

  @override
  void initState() {
    super.initState();
    _cartController = Get.find<CartController>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Cart'),
        elevation: 0,
        backgroundColor: AppColors.white,
      ),
      body: Obx(
        () => _cartController.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 80,
                      color: AppColors.grey.withOpacity(0.5),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Your cart is empty',
                      style: AppTextStyles.heading2,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Add some delicious food to get started',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: 200,
                      child: PrimaryButton(
                        label: 'Continue Shopping',
                        onPressed: () => Get.back(),
                      ),
                    ),
                  ],
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(AppTheme.spacing16),
                      itemCount: _cartController.items.length,
                      itemBuilder: (context, index) {
                        final item = _cartController.items[index];
                        return CartItemListTile(
                          item: item,
                          onIncrement: () {
                            _cartController.updateItemQuantity(
                              item.id,
                              item.quantity + 1,
                            );
                          },
                          onDecrement: () {
                            _cartController.updateItemQuantity(
                              item.id,
                              item.quantity - 1,
                            );
                          },
                          onRemove: () {
                            _cartController.removeItem(item.id);
                          },
                        );
                      },
                    ),
                  ),
                  // Summary
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(AppTheme.largeRadius),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.black.withOpacity(0.08),
                          blurRadius: 8,
                          offset: const Offset(0, -2),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(AppTheme.spacing16),
                    child: Column(
                      children: [
                        // Breakdown
                        _buildSummaryRow('Subtotal',
                            AppUtils.formatPrice(_cartController.subtotal)),
                        _buildSummaryRow('Tax (20%)',
                            AppUtils.formatPrice(_cartController.tax)),
                        _buildSummaryRow('Delivery',
                            AppUtils.formatPrice(_cartController.deliveryFee)),
                        const Divider(
                            color: AppColors.greyBorder,
                            height: AppTheme.spacing20),
                        _buildSummaryRow(
                          'Total',
                          AppUtils.formatPrice(_cartController.total),
                          isTotal: true,
                        ),
                        const SizedBox(height: AppTheme.spacing16),
                        // Checkout Button
                        PrimaryButton(
                          label: 'Proceed to Checkout',
                          onPressed: () =>
                              Get.toNamed(AppRoutes.checkout),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal ? AppTextStyles.bodyLarge.copyWith(
              fontWeight: FontWeight.w600,
            ) : AppTextStyles.bodyMedium,
          ),
          Text(
            value,
            style: isTotal ? AppTextStyles.bodyLarge.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ) : AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }
}
