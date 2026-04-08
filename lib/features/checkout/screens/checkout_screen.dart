import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/features/checkout/controller/checkout_controller.dart';
import 'package:mobi_kio/core/theme/app_colors.dart';
import 'package:mobi_kio/core/theme/app_text_styles.dart';
import 'package:mobi_kio/core/theme/app_theme.dart';
import 'package:mobi_kio/core/utils/app_utils.dart';
import 'package:mobi_kio/widgets/buttons/app_buttons.dart';
import 'package:mobi_kio/widgets/inputs/app_inputs.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  late CheckoutController _checkoutController;

  @override
  void initState() {
    super.initState();
    _checkoutController = Get.put(CheckoutController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Checkout'),
        elevation: 0,
        backgroundColor: AppColors.white,
      ),
      body: Obx(
        () => _checkoutController.checkout.value == null
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(AppTheme.spacing16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Delivery Address
                    Text(
                      'Delivery Address',
                      style: AppTextStyles.heading3,
                    ),
                    const SizedBox(height: 12),
                    CustomTextField(
                      label: '',
                      hint: 'Enter delivery address',
                      onChanged: (value) {
                        _checkoutController.updateDeliveryAddress(value);
                      },
                    ),
                    const SizedBox(height: AppTheme.spacing20),
                    // Payment Method
                    Text(
                      'Payment Method',
                      style: AppTextStyles.heading3,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.greyBorder),
                        borderRadius:
                            BorderRadius.circular(AppTheme.mediumRadius),
                      ),
                      child: Column(
                        children: List.generate(
                          _checkoutController.paymentMethods.length,
                          (index) {
                            final method =
                                _checkoutController.paymentMethods[index];
                            return Column(
                              children: [
                                if (index > 0)
                                  const Divider(
                                    color: AppColors.greyBorder,
                                    height: 0,
                                  ),
                                RadioListTile(
                                  value: method,
                                  groupValue: _checkoutController
                                      .selectedPaymentMethod.value,
                                  onChanged: (value) {
                                    if (value != null) {
                                      _checkoutController
                                          .selectPaymentMethod(value);
                                    }
                                  },
                                  title: Text(
                                    method,
                                    style: AppTextStyles.bodyMedium,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacing20),
                    // Special Instructions
                    CustomTextField(
                      label: 'Special Instructions (Optional)',
                      hint: 'Any special requests?',
                      maxLines: 3,
                      onChanged: (value) {
                        _checkoutController
                            .updateSpecialInstructions(value);
                      },
                    ),
                    const SizedBox(height: AppTheme.spacing20),
                    // Order Summary
                    Container(
                      padding: const EdgeInsets.all(AppTheme.spacing16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius:
                            BorderRadius.circular(AppTheme.mediumRadius),
                        border: Border.all(color: AppColors.greyBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order Summary',
                            style: AppTextStyles.heading3,
                          ),
                          const SizedBox(height: 12),
                          _buildSummaryRow(
                            'Subtotal',
                            AppUtils.formatPrice(
                              _checkoutController.checkout.value!.subtotal,
                            ),
                          ),
                          _buildSummaryRow(
                            'Tax (20%)',
                            AppUtils.formatPrice(
                              _checkoutController.checkout.value!.tax,
                            ),
                          ),
                          _buildSummaryRow(
                            'Delivery',
                            AppUtils.formatPrice(
                              _checkoutController.checkout.value!.deliveryFee,
                            ),
                          ),
                          const Divider(
                            color: AppColors.greyBorder,
                            height: AppTheme.spacing16,
                          ),
                          _buildSummaryRow(
                            'Total',
                            AppUtils.formatPrice(
                              _checkoutController.checkout.value!.totalAmount,
                            ),
                            isTotal: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTheme.spacing20),
                    // Place Order Button
                    Obx(
                      () => PrimaryButton(
                        label: 'Place Order',
                        isLoading:
                            _checkoutController.isLoading.value,
                        onPressed: () {
                          _checkoutController.placeOrder();
                        },
                      ),
                    ),
                  ],
                ),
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
            style: isTotal
                ? AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  )
                : AppTextStyles.bodyMedium,
          ),
          Text(
            value,
            style: isTotal
                ? AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  )
                : AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }
}
