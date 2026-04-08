import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/common/color_extension.dart';
import 'package:mobi_kio/core/theme/app_text_styles.dart';
import 'package:mobi_kio/core/theme/app_theme.dart';
import 'package:mobi_kio/features/home/controller/home_controller.dart';
import 'package:mobi_kio/widgets/inputs/app_inputs.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: TColor.background,
          appBar: AppBar(
            backgroundColor: TColor.primary,
            elevation: 0,
            automaticallyImplyLeading: false,
            title: Text(
              'Mobikio',
              style: AppTextStyles.heading2.copyWith(
                color: TColor.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: false,
          ),
          body: Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(AppTheme.spacing16),
                child: SearchTextField(
                  hint: 'Search for food...',
                  onChanged: controller.updateSearchQuery,
                ),
              ),
              // Category Filter
              if (controller.categories.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.spacing16),
                  child: SizedBox(
                    height: 50,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.categories.length,
                      itemBuilder: (context, index) {
                        var category = controller.categories[index];
                        bool isSelected =
                            controller.selectedCategory == category.id;
                        return GestureDetector(
                          onTap: () =>
                              controller.selectCategory(category.id),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppTheme.spacing16,
                              vertical: AppTheme.spacing8,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? TColor.primary
                                  : TColor.cardBackground,
                              borderRadius: BorderRadius.circular(
                                  AppTheme.mediumRadius),
                              border: !isSelected
                                  ? Border.all(color: TColor.greyBorder)
                                  : null,
                            ),
                            child: Center(
                              child: Text(
                                category.name,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: isSelected
                                      ? TColor.white
                                      : TColor.primaryText,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: AppTheme.spacing12),
                    ),
                  ),
                ),
              const SizedBox(height: AppTheme.spacing16),
              // Food Grid
              Expanded(
                child: controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : controller.filteredFoods.isEmpty
                        ? Center(
                            child: Text(
                              'No foods available',
                              style: AppTextStyles.bodyLarge.copyWith(
                                color: TColor.secondaryText,
                              ),
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.all(
                                AppTheme.spacing16),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.8,
                              crossAxisSpacing: AppTheme.spacing12,
                              mainAxisSpacing: AppTheme.spacing12,
                            ),
                            itemCount: controller.filteredFoods.length,
                            itemBuilder: (context, index) {
                              var food = controller.filteredFoods[index];
                              return GestureDetector(
                                onTap: () {
                                  Get.snackbar('Info',
                                      'Product: ${food.name}');
                                },
                                child: Card(
                                  elevation: 4,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                        AppTheme.mediumRadius),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(
                                        AppTheme.spacing8),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: double.infinity,
                                          height: 80,
                                          decoration: BoxDecoration(
                                            color: TColor.lightGrey,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Icon(
                                            Icons.fastfood,
                                            color: TColor.primary,
                                          ),
                                        ),
                                        const SizedBox(
                                            height: AppTheme.spacing8),
                                        Text(
                                          food.name,
                                          style: AppTextStyles.bodyMedium
                                              .copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const Spacer(),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                          children: [
                                            Text(
                                              '\£${food.price}',
                                              style: AppTextStyles
                                                  .bodyLarge
                                                  .copyWith(
                                                color: TColor.primary,
                                                fontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                Icon(Icons.star,
                                                    color:
                                                        TColor.ratingGold,
                                                    size: 16),
                                                const SizedBox(width: 4),
                                                Text(
                                                  '${food.rating}',
                                                  style: AppTextStyles
                                                      .bodySmall,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}
