import 'package:get/get.dart';
import 'package:mobi_kio/features/product/models/food_model.dart';
import 'package:mobi_kio/services/mock/mock_data.dart';
import 'package:mobi_kio/features/home/models/category_model.dart';

class HomeController extends GetxController {
  final isLoading = true.obs; // Start as loading
  final foods = <FoodModel>[].obs;
  final categories = <CategoryModel>[].obs;
  final selectedCategory = Rxn<String>(); // Use Rxn for nullable
  final searchQuery = ''.obs;
  final hasError = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      isLoading(true);
      hasError(false);
      errorMessage('');

      // Fetch categories
      final fetchedCategories = await MockData.fetchCategories();
      if (fetchedCategories.isNotEmpty) {
        categories.assignAll(fetchedCategories);
        // Set first category as default
        selectedCategory.value = fetchedCategories[0].id;
      } else {
        throw Exception('No categories available');
      }

      // Fetch all foods
      final fetchedFoods = await MockData.fetchAllFoods();
      if (fetchedFoods.isNotEmpty) {
        foods.assignAll(fetchedFoods);
      }
    } catch (e) {
      hasError(true);
      errorMessage('Error loading data: ${e.toString()}');
      print('Error fetching data: $e');
    } finally {
      isLoading(false);
    }
  }

  void selectCategory(String categoryId) {
    selectedCategory.value = categoryId;
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  /// Get filtered foods with proper safety checks
  List<FoodModel> get filteredFoods {
    if (foods.isEmpty) return [];

    List<FoodModel> filtered = [...foods]; // Create a copy

    // Filter by category - use safe comparison
    final currentCategory = selectedCategory.value;
    if (currentCategory != null && currentCategory.isNotEmpty) {
      filtered = filtered.where((food) {
        return food.category.toLowerCase() == currentCategory.toLowerCase();
      }).toList();
    }

    // Filter by search query - use safe string operations
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isNotEmpty) {
      filtered = filtered.where((food) {
        return food.name.toLowerCase().contains(query) ||
            food.description.toLowerCase().contains(query);
      }).toList();
    }

    return filtered;
  }

  /// Get popular foods with proper safety
  List<FoodModel> get popularFoods {
    if (foods.isEmpty) return [];
    return foods.where((food) => food.rating >= 4.5).toList();
  }

  /// Get food by category with safety
  List<FoodModel> getFoodsByCategory(String categoryId) {
    if (foods.isEmpty || categoryId.isEmpty) return [];
    return foods
        .where((food) =>
            food.category.toLowerCase() == categoryId.toLowerCase())
        .toList();
  }
}

