import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/features/product/controller/product_controller.dart';
import 'package:mobi_kio/core/theme/app_colors.dart';
import 'package:mobi_kio/core/theme/app_text_styles.dart';
import 'package:mobi_kio/core/theme/app_theme.dart';
import 'package:mobi_kio/core/utils/app_utils.dart';
import 'package:mobi_kio/widgets/buttons/app_buttons.dart';
import 'package:mobi_kio/widgets/loaders/app_loaders.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({Key? key}) : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late ProductController _productController;

  @override
  void initState() {
    super.initState();
    _productController = Get.put(ProductController());
    final foodId = Get.arguments as String;
    _productController.fetchFoodById(foodId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(
        () => _productController.isLoading.value
            ? const FullScreenLoader(message: 'Loading...')
            : _productController.food.value == null
                ? Scaffold(
                    appBar: AppBar(),
                    body: const Center(
                      child: Text('Food not found'),
                    ),
                  )
                : _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    final food = _productController.food.value!;
    return CustomScrollView(
      slivers: [
        // Image Header
        SliverAppBar(
          expandedHeight: 300,
          pinned: true,
          elevation: 0,
          backgroundColor: AppColors.white,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              color: AppColors.lightGrey,
              child: Image.asset(
                food.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.image_not_supported, size: 100);
                },
              ),
            ),
          ),
        ),
        // Content
        SliverToBoxAdapter(
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppTheme.largeRadius),
              ),
            ),
            padding: const EdgeInsets.all(AppTheme.spacing20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and Rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        food.name,
                        style: AppTextStyles.heading1,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.spacing8,
                        vertical: AppTheme.spacing4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.ratingGold.withOpacity(0.1),
                        borderRadius:
                            BorderRadius.circular(AppTheme.mediumRadius),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.star,
                            size: 16,
                            color: AppColors.ratingGold,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            food.rating.toString(),
                            style: AppTextStyles.bodySmall.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.ratingGold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${food.reviewCount} reviews',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppTheme.spacing20),
                // Price
                Row(
                  children: [
                    if (food.discountedPrice != null)
                      Text(
                        AppUtils.formatPrice(food.price),
                        style: AppTextStyles.bodyLarge.copyWith(
                          decoration: TextDecoration.lineThrough,
                          color: AppColors.grey,
                        ),
                      ),
                    if (food.discountedPrice != null)
                      const SizedBox(width: 8),
                    Text(
                      AppUtils.formatPrice(
                        food.discountedPrice ?? food.price,
                      ),
                      style: AppTextStyles.display2.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTheme.spacing20),
                // Description
                Text(
                  'Description',
                  style: AppTextStyles.heading3,
                ),
                const SizedBox(height: 8),
                Text(
                  food.description,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: AppTheme.spacing20),
                // Prep Time & Calories
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(AppTheme.spacing12),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius:
                              BorderRadius.circular(AppTheme.mediumRadius),
                          border: Border.all(color: AppColors.greyBorder),
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.schedule,
                                color: AppColors.primary, size: 24),
                            const SizedBox(height: 4),
                            Text(
                              '${food.preparationTime}m',
                              style: AppTextStyles.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: AppTheme.spacing12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(AppTheme.spacing12),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius:
                              BorderRadius.circular(AppTheme.mediumRadius),
                          border: Border.all(color: AppColors.greyBorder),
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.local_fire_department,
                                color: AppColors.error, size: 24),
                            const SizedBox(height: 4),
                            Text(
                              '${food.calories} cal',
                              style: AppTextStyles.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTheme.spacing20),
                // Ingredients
                Text(
                  'Ingredients',
                  style: AppTextStyles.heading3,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: food.ingredients
                      .map(
                        (ingredient) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(
                              AppTheme.smallRadius,
                            ),
                          ),
                          child: Text(
                            ingredient,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: AppTheme.spacing32),
                // Quantity and Add to Cart
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius:
                            BorderRadius.circular(AppTheme.mediumRadius),
                        border: Border.all(color: AppColors.greyBorder),
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () =>
                                _productController.decrementQuantity(),
                            child: const Padding(
                              padding: EdgeInsets.all(12),
                              child: Icon(Icons.remove,
                                  color: AppColors.black),
                            ),
                          ),
                          Obx(
                            () => Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Text(
                                _productController.quantity.toString(),
                                style: AppTextStyles.bodyLarge.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () =>
                                _productController.incrementQuantity(),
                            child: const Padding(
                              padding: EdgeInsets.all(12),
                              child: Icon(Icons.add,
                                  color: AppColors.primary),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppTheme.spacing12),
                    Expanded(
                      child: PrimaryButton(
                        label: 'Add to Cart',
                        onPressed: () => _productController.addToCart(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
