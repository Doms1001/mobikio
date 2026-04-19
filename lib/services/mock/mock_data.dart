import 'package:mobi_kio/features/product/models/food_model.dart';
import 'package:mobi_kio/features/home/models/category_model.dart';
import 'package:mobi_kio/features/auth/models/user_model.dart';
import 'package:mobi_kio/features/orders/models/order_model.dart';
import 'package:mobi_kio/features/cart/models/cart_item_model.dart';
import 'package:mobi_kio/core/constants/app_constants.dart';

class MockData {
  // Categories
  static List<CategoryModel> categories = [
    CategoryModel(
      id: '1',
      name: 'Burgers',
      imageUrl: 'assets/images/burgers.png',
      itemCount: 12,
    ),
    CategoryModel(
      id: '2',
      name: 'Pizza',
      imageUrl: 'assets/images/pizza.png',
      itemCount: 8,
    ),
    CategoryModel(
      id: '3',
      name: 'Salads',
      imageUrl: 'assets/images/salads.png',
      itemCount: 6,
    ),
    CategoryModel(
      id: '4',
      name: 'Desserts',
      imageUrl: 'assets/images/desserts.png',
      itemCount: 10,
    ),
    CategoryModel(
      id: '5',
      name: 'Beverages',
      imageUrl: 'assets/images/beverages.png',
      itemCount: 15,
    ),
  ];

  // All Foods
  static List<FoodModel> allFoods = [
    // Burgers
    FoodModel(
      id: 'food_1',
      name: 'Classic Burger',
      description:
          'Juicy beef patty with fresh lettuce, tomato, and special sauce',
      price: 8.99,
      discountedPrice: 7.49,
      imageUrl: 'assets/images/burgers/classic_burger.png',
      category: 'Burgers',
      rating: 4.8,
      reviewCount: 234,
      preparationTime: 15,
      isAvailable: true,
      ingredients: [
        'Beef Patty',
        'Lettuce',
        'Tomato',
        'Onion',
        'Special Sauce',
      ],
      allergyInfo: 'Contains: Gluten, Dairy',
      calories: 520,
    ),
    FoodModel(
      id: 'food_2',
      name: 'Cheese Deluxe',
      description: 'Double patty with melted cheddar, bacon, and crispy fries',
      price: 10.99,
      discountedPrice: null,
      imageUrl: 'assets/images/burgers/cheese_deluxe.png',
      category: 'Burgers',
      rating: 4.6,
      reviewCount: 189,
      preparationTime: 18,
      isAvailable: true,
      ingredients: [
        'Double Beef',
        'Cheddar Cheese',
        'Bacon',
        'Lettuce',
        'Tomato',
      ],
      allergyInfo: 'Contains: Gluten, Dairy, Dairy',
      calories: 680,
    ),
    FoodModel(
      id: 'food_3',
      name: 'Spicy Inferno',
      description:
          'Hot jalapenos, ghost pepper sauce, and crispy onions on beef',
      price: 9.99,
      discountedPrice: 8.49,
      imageUrl: 'assets/images/burgers/spicy_inferno.png',
      category: 'Burgers',
      rating: 4.7,
      reviewCount: 156,
      preparationTime: 16,
      isAvailable: true,
      ingredients: ['Beef Patty', 'Jalapenos', 'Ghost Pepper Sauce', 'Onions'],
      allergyInfo: 'Contains: Gluten, Spicy',
      calories: 540,
    ),
    FoodModel(
      id: 'food_4',
      name: 'Veggie Supreme',
      description: 'Plant-based patty with fresh veggies and herb mayo',
      price: 7.99,
      discountedPrice: null,
      imageUrl: 'assets/images/burgers/veggie_supreme.png',
      category: 'Burgers',
      rating: 4.5,
      reviewCount: 98,
      preparationTime: 12,
      isAvailable: true,
      ingredients: [
        'Veggie Patty',
        'Lettuce',
        'Tomato',
        'Cucumber',
        'Herb Mayo',
      ],
      allergyInfo: 'Contains: Gluten',
      calories: 380,
    ),

    // Pizza
    FoodModel(
      id: 'food_5',
      name: 'Margherita',
      description: 'Fresh mozzarella, tomato sauce, and basil on thin crust',
      price: 11.99,
      discountedPrice: 9.99,
      imageUrl: 'assets/images/pizza/margherita.png',
      category: 'Pizza',
      rating: 4.9,
      reviewCount: 312,
      preparationTime: 20,
      isAvailable: true,
      ingredients: ['Tomato Sauce', 'Mozzarella', 'Basil', 'Olive Oil'],
      allergyInfo: 'Contains: Gluten, Dairy',
      calories: 620,
    ),
    FoodModel(
      id: 'food_6',
      name: 'Pepperoni Feast',
      description: 'Loaded with pepperoni, mozzarella, and perfect spices',
      price: 12.99,
      discountedPrice: null,
      imageUrl: 'assets/images/pizza/pepperoni.png',
      category: 'Pizza',
      rating: 4.7,
      reviewCount: 287,
      preparationTime: 22,
      isAvailable: true,
      ingredients: ['Pepperoni', 'Mozzarella', 'Tomato Sauce', 'Italian Herbs'],
      allergyInfo: 'Contains: Gluten, Dairy, Processed Meat',
      calories: 720,
    ),
    FoodModel(
      id: 'food_7',
      name: 'Vegetarian Pizza',
      description: 'Colorful mix of fresh vegetables with mozzarella',
      price: 10.99,
      discountedPrice: 8.99,
      imageUrl: 'assets/images/pizza/vegetarian.png',
      category: 'Pizza',
      rating: 4.6,
      reviewCount: 145,
      preparationTime: 20,
      isAvailable: true,
      ingredients: [
        'Bell Peppers',
        'Mushrooms',
        'Onions',
        'Olives',
        'Mozzarella',
      ],
      allergyInfo: 'Contains: Gluten, Dairy',
      calories: 580,
    ),

    // Salads
    FoodModel(
      id: 'food_8',
      name: 'Caesar Salad',
      description:
          'Crisp romaine, parmesan, croutons, and creamy caesar dressing',
      price: 7.99,
      discountedPrice: null,
      imageUrl: 'assets/images/salads/caesar.png',
      category: 'Salads',
      rating: 4.5,
      reviewCount: 122,
      preparationTime: 8,
      isAvailable: true,
      ingredients: ['Romaine', 'Parmesan', 'Croutons', 'Caesar Dressing'],
      allergyInfo: 'Contains: Dairy, Gluten',
      calories: 380,
    ),
    FoodModel(
      id: 'food_9',
      name: 'Greek Salad',
      description: 'Feta cheese, olives, tomatoes, and cucumber with olive oil',
      price: 8.99,
      discountedPrice: 7.49,
      imageUrl: 'assets/images/salads/greek.png',
      category: 'Salads',
      rating: 4.8,
      reviewCount: 178,
      preparationTime: 10,
      isAvailable: true,
      ingredients: [
        'Cherry Tomatoes',
        'Cucumber',
        'Feta',
        'Olives',
        'Red Onion',
      ],
      allergyInfo: 'Contains: Dairy',
      calories: 320,
    ),

    // Desserts
    FoodModel(
      id: 'food_10',
      name: 'Chocolate Cake',
      description: 'Rich, moist chocolate cake with creamy frosting',
      price: 4.99,
      discountedPrice: null,
      imageUrl: 'assets/images/desserts/chocolate_cake.png',
      category: 'Desserts',
      rating: 4.9,
      reviewCount: 298,
      preparationTime: 5,
      isAvailable: true,
      ingredients: ['Cocoa', 'Flour', 'Sugar', 'Eggs', 'Butter'],
      allergyInfo: 'Contains: Gluten, Eggs, Dairy',
      calories: 450,
    ),
    FoodModel(
      id: 'food_11',
      name: 'Strawberry Cheesecake',
      description: 'Creamy cheesecake topped with fresh strawberries',
      price: 5.99,
      discountedPrice: 4.99,
      imageUrl: 'assets/images/desserts/cheesecake.png',
      category: 'Desserts',
      rating: 4.8,
      reviewCount: 201,
      preparationTime: 5,
      isAvailable: true,
      ingredients: ['Cream Cheese', 'Graham Crust', 'Strawberries', 'Sugar'],
      allergyInfo: 'Contains: Dairy, Gluten',
      calories: 520,
    ),

    // Beverages
    FoodModel(
      id: 'food_12',
      name: 'Iced Coffee',
      description: 'Refreshing iced coffee with a smooth, rich flavor',
      price: 3.99,
      discountedPrice: null,
      imageUrl: 'assets/images/beverages/iced_coffee.png',
      category: 'Beverages',
      rating: 4.6,
      reviewCount: 456,
      preparationTime: 5,
      isAvailable: true,
      ingredients: ['Espresso', 'Ice', 'Milk', 'Sugar'],
      allergyInfo: 'Contains: Dairy, Caffeine',
      calories: 120,
    ),
    FoodModel(
      id: 'food_13',
      name: 'Fresh Orange Juice',
      description: 'Freshly squeezed orange juice, no added sugar',
      price: 3.49,
      discountedPrice: 2.99,
      imageUrl: 'assets/images/beverages/orange_juice.png',
      category: 'Beverages',
      rating: 4.7,
      reviewCount: 334,
      preparationTime: 3,
      isAvailable: true,
      ingredients: ['Fresh Oranges'],
      allergyInfo: 'No known allergens',
      calories: 110,
    ),
  ];

  // Popular Foods
  static List<FoodModel> getPopularFoods() {
    return allFoods.where((food) => food.rating >= 4.7).toList();
  }

  // Get foods by category
  static List<FoodModel> getFoodsByCategory(String category) {
    return allFoods.where((food) => food.category == category).toList();
  }

  // Search foods
  static List<FoodModel> searchFoods(String query) {
    if (query.isEmpty) return allFoods;
    return allFoods
        .where(
          (food) =>
              food.name.toLowerCase().contains(query.toLowerCase()) ||
              food.description.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  // Simulated User
  static UserModel currentUser = UserModel(
    id: 'user_1',
    name: 'Mang Juan',
    email: 'mang.juan@example.com',
    phone: '+63 912 345 6789',
    profileImageUrl: 'assets/images/profile/user.png',
    address: '123 Sampaguita Street',
    city: 'Binan',
    postalCode: '4024',
    isVerified: true,
  );

  // Simulated Orders for user
  static List<OrderModel> getUserOrders(String userId) {
    return [
      OrderModel(
        id: 'order_1',
        userId: userId,
        items: [
          CartItemModel(
            id: 'cart_1',
            food: allFoods[0],
            quantity: 2,
            specialInstructions: ['No onions'],
          ),
          CartItemModel(id: 'cart_2', food: allFoods[12], quantity: 1),
        ],
        subtotal: 21.97,
        tax: 4.39,
        deliveryFee: 3.00,
        totalAmount: 29.36,
        status: OrderStatus.completed,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        estimatedDeliveryTime: DateTime.now().subtract(
          const Duration(days: 2, hours: 1),
        ),
        paymentMethod: 'Credit Card',
        deliveryAddress: '123 Sampaguita Street, Binan',
        specialInstructions: 'Leave at door',
      ),
      OrderModel(
        id: 'order_2',
        userId: userId,
        items: [CartItemModel(id: 'cart_3', food: allFoods[4], quantity: 1)],
        subtotal: 11.99,
        tax: 2.40,
        deliveryFee: 2.50,
        totalAmount: 16.89,
        status: OrderStatus.completed,
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
        estimatedDeliveryTime: DateTime.now().subtract(
          const Duration(hours: 5),
        ),
        paymentMethod: 'Debit Card',
        deliveryAddress: '123 Sampaguita Street, Binan',
        specialInstructions: '',
      ),
    ];
  }

  // Simulate API delays
  static Future<List<FoodModel>> fetchAllFoods() async {
    await Future.delayed(mockDelay);
    return allFoods;
  }

  static Future<List<FoodModel>> fetchFoodsByCategory(String category) async {
    await Future.delayed(mockDelay);
    return getFoodsByCategory(category);
  }

  static Future<FoodModel?> fetchFoodById(String foodId) async {
    await Future.delayed(mockDelay);
    try {
      return allFoods.firstWhere((food) => food.id == foodId);
    } catch (e) {
      return null;
    }
  }

  static Future<List<CategoryModel>> fetchCategories() async {
    await Future.delayed(mockDelay);
    return categories;
  }

  static Future<UserModel> fetchUserProfile(String userId) async {
    await Future.delayed(mockDelay);
    return currentUser;
  }

  static Future<bool> updateUserProfile(UserModel user) async {
    await Future.delayed(mockDelay);
    currentUser = user;
    return true;
  }

  static Future<List<OrderModel>> fetchUserOrders(String userId) async {
    await Future.delayed(mockDelay);
    return getUserOrders(userId);
  }

  static Future<OrderModel?> fetchOrderById(String orderId) async {
    await Future.delayed(mockDelay);
    final orders = getUserOrders(currentUser.id);
    try {
      return orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  static Future<OrderModel> placeOrder(OrderModel order) async {
    await Future.delayed(mockDelay);
    // Simulate order placement
    return order.copyWith(status: OrderStatus.confirmed);
  }

  // Auth related mocks
  static Future<UserModel?> login(String email, String password) async {
    await Future.delayed(mockDelay);
    if (email == 'test@example.com' && password == 'password123') {
      return currentUser;
    }
    return null;
  }

  static Future<UserModel> register(
    String name,
    String email,
    String password,
    String phone,
  ) async {
    await Future.delayed(mockDelay);
    final newUser = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      phone: phone,
      profileImageUrl: 'assets/images/profile/default_user.png',
      address: '',
      city: '',
      postalCode: '',
      isVerified: false,
    );
    currentUser = newUser;
    return newUser;
  }

  static Future<bool> logout() async {
    await Future.delayed(mockDelay);
    return true;
  }
}
