import 'package:get/get.dart';
import 'package:mobi_kio/features/product/models/food_model.dart';
import 'package:mobi_kio/services/mock/mock_data.dart';

class HomeController extends GetxController {
  final isLoading = false.obs;
  final foods = <FoodModel>[].obs;
  final categories = <CategoryModel>[].obs;
  final selectedCategory = ''.obs;
  final searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  void fetchData() async {
    isLoading(true);
    try {
      // Fetch categories
      final fetchedCategories = await MockData.fetchCategories();
      categories.addAll(fetchedCategories);

      // Fetch all foods
      final fetchedFoods = await MockData.fetchAllFoods();
      foods.addAll(fetchedFoods);

      if (categories.isNotEmpty) {
        selectedCategory.value = categories[0].name;
      }
    } catch (e) {
      print('Error fetching data: $e');
    } finally {
      isLoading(false);
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  List<FoodModel> get filteredFoods {
    List<FoodModel> filtered = foods;

    // Filter by category
    if (selectedCategory.isNotEmpty && selectedCategory.value != 'All') {
      filtered = filtered
          .where((food) => food.category == selectedCategory.value)
          .toList();
    }

    // Filter by search query
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((food) =>
              food.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
              food.description
                  .toLowerCase()
                  .contains(searchQuery.value.toLowerCase()))
          .toList();
    }

    return filtered;
  }

  List<FoodModel> get popularFoods {
    return foods.where((food) => food.rating >= 4.7).toList();
  }
}

// For future imports
import 'package:mobi_kio/features/home/models/category_model.dart';
