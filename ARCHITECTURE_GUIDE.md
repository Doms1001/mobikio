# Mobikio - Food Ordering Kiosk App
## Production-Ready Flutter Architecture Guide

### 📋 Project Overview
This is a **frontend-only, production-ready Flutter application** for a food ordering kiosk called **Mobikio**. The app simulates real-world behavior using structured mock data and is fully prepared for backend API integration.

---

## 🏗 Architecture Overview

### Data Flow Architecture
```
┌──────────────┐
│   UI Layer   │ (Screens / Widgets)
│  (Stateless) │
└──────┬───────┘
       │
       │ (Display data & user events)
       ▼
┌──────────────────┐
│  GetX Controller │ (Business Logic & State)
│   (Observable)   │
└──────┬───────────┘
       │
       │ (Fetch/Process data)
       ▼
┌──────────────────┐
│   Mock Service   │ (Data Layer)
│  (Future-ready)  │
└──────────────────┘
```

### Key Principles
✅ **UI Never Directly Accesses Data** - All through controllers  
✅ **Controllers Handle State Management** - Using GetX  
✅ **Mock Data Simulates API Responses** - Easy future migration  
✅ **Structured Models** - JSON serialization ready  
✅ **Reusable Widgets** - DRY principles throughout  
✅ **Clean Separation of Concerns** - Each feature isolated  

---

## 📁 Project Structure (Detailed)

```
lib/
├── main.dart                         # App entry point
│
├── config/
│   └── app_config.dart             # Controller initialization & setup
│
├── core/
│   ├── constants/
│   │   └── app_constants.dart      # App-wide constants
│   ├── routes/
│   │   └── app_routes.dart         # Named routes & navigation
│   ├── theme/
│   │   ├── app_colors.dart         # Color palette
│   │   ├── app_text_styles.dart    # Typography
│   │   └── app_theme.dart          # Theme configuration
│   └── utils/
│       └── app_utils.dart          # Utility functions (formatting, validation)
│
├── services/
│   └── mock/
│       └── mock_data.dart          # All mock data & simulated APIs
│
├── features/
│   ├── splash/screens/
│   │   └── splash_screen.dart
│   ├── onboarding/screens/
│   │   └── onboarding_screen.dart
│   ├── auth/
│   │   ├── screens/
│   │   │   ├── login_screen.dart
│   │   │   └── register_screen.dart
│   │   ├── controller/
│   │   │   └── auth_controller.dart
│   │   └── models/
│   │       └── user_model.dart
│   ├── home/
│   │   ├── screens/
│   │   │   └── home_screen.dart
│   │   ├── controller/
│   │   │   └── home_controller.dart
│   │   └── models/
│   │       └── category_model.dart
│   ├── product/
│   │   ├── screens/
│   │   │   └── product_detail_screen.dart
│   │   ├── controller/
│   │   │   └── product_controller.dart
│   │   └── models/
│   │       └── food_model.dart
│   ├── cart/
│   │   ├── screens/
│   │   │   └── cart_screen.dart
│   │   ├── controller/
│   │   │   └── cart_controller.dart
│   │   └── models/
│   │       └── cart_item_model.dart
│   ├── checkout/
│   │   ├── screens/
│   │   │   └── checkout_screen.dart
│   │   ├── controller/
│   │   │   └── checkout_controller.dart
│   │   └── models/
│   │       └── checkout_model.dart
│   ├── orders/
│   │   ├── screens/
│   │   │   └── orders_screen.dart
│   │   ├── controller/
│   │   │   └── orders_controller.dart
│   │   └── models/
│   │       └── order_model.dart
│   ├── profile/
│   │   ├── screens/
│   │   │   └── profile_screen.dart
│   │   ├── controller/
│   │   │   └── profile_controller.dart
│   │   └── models/ (uses user_model.dart)
│   └── navigation/
│       ├── screens/
│       │   └── main_tab_view.dart
│       └── controller/
│           └── navigation_controller.dart
│
└── widgets/
    ├── buttons/
    │   └── app_buttons.dart         # PrimaryButton, SecondaryButton, IconButton
    ├── cards/
    │   └── app_cards.dart           # FoodCard, CategoryCard
    ├── inputs/
    │   └── app_inputs.dart          # CustomTextField, SearchTextField
    ├── lists/
    │   └── app_lists.dart           # CartItemListTile, OrderListTile
    ├── dialogs/
    │   └── app_dialogs.dart         # ConfirmationDialog, InfoDialog
    └── loaders/
        └── app_loaders.dart         # LoadingSpinner, FullScreenLoader, ShimmerLoader
```

---

## 🎮 Controllers & State Management (GetX)

### CartController
```dart
// Always available globally
Get.find<CartController>()  // Access from anywhere

// Methods:
- addItem(food, quantity)
- removeItem(cartItemId)
- updateItemQuantity(cartItemId, quantity)
- clearCart()

// Observable fields:
- items (Rx<List<CartItemModel>>)
- subtotal, tax, total (calculated properties)
```

### HomeController
```dart
// Fetches foods & categories from MockData
final foods = <FoodModel>[].obs;
final categories = <CategoryModel>[].obs;
final selectedCategory = ''.obs;

// Methods:
- fetchData()
- selectCategory(category)
```

### AuthController
```dart
// Persistent auth state
final user = Rx<UserModel?>(null);
final isAuthenticated = false.obs;

// Methods:
- login(email, password)
- register(name, email, password, phone)
- logout()
```

### ProductController
```dart
// Display single product
final food = Rx<FoodModel?>(null);
final quantity = 1.obs;

// Methods:
- fetchFoodById(foodId)
- incrementQuantity(), decrementQuantity()
- addToCart()
```

### CheckoutController, OrdersController, ProfileController
See their respective files in `lib/features/*/controller/`

---

## 📦 Models & Data

### FoodModel
```dart
FoodModel(
  id, name, description, price, discountedPrice, imageUrl,
  category, rating, reviewCount, preparationTime,
  isAvailable, ingredients, allergyInfo, calories
)
```

### UserModel
```dart
UserModel(
  id, name, email, phone, profileImageUrl,
  address, city, postalCode, isVerified
)
```

### OrderModel
```dart
OrderModel(
  id, userId, items, subtotal, tax, deliveryFee, totalAmount,
  status (pending/confirmed/preparing/readyForPickup/completed/cancelled),
  createdAt, estimatedDeliveryTime,
  paymentMethod, deliveryAddress, specialInstructions
)
```

---

## 🎨 Theming & Styling

### Color System
- **Primary**: `#FF6B35` (Orange)
- **Secondary**: `#004E89` (Blue)
- **Neutral**: Black, White, Grey shades
- **Status**: Success, Error, Warning, Info

All in [lib/core/theme/app_colors.dart](lib/core/theme/app_colors.dart)

### Typography
- **Display**: 32px, 28px
- **Heading**: 24px, 20px, 18px
- **Body**: 16px, 14px, 12px
- **Caption**: 11px

All in [lib/core/theme/app_text_styles.dart](lib/core/theme/app_text_styles.dart)

### Spacing & Radius
- Spacing: 2, 4, 8, 12, 16, 20, 24, 32px
- Border Radius: 8px (small), 12px (medium), 16px (large)

---

## 🔌 Mock Data Service

### Location: `lib/services/mock/mock_data.dart`

### Features
- **13 realistic food items** across 5 categories
- **Simulated network delays** (800ms default)
- **Full CRUD operations** for testing
- **User authentication** (test@example.com / password123)
- **Order history** with various statuses

### Example Usage
```dart
// Fetch all foods
final foods = await MockData.fetchAllFoods();

// Get foods by category
final burgers = await MockData.getFoodsByCategory('Burgers');

// Login user
final user = await MockData.login('test@example.com', 'password123');

// Place order
final order = await MockData.placeOrder(orderModel);
```

---

## 🎯 Features Implemented

### 1. Splash Screen
- Logo animation
- Loading indicator
- Auto-navigation to onboarding

### 2. Onboarding
- 3-step guided tour
- Page indicators
- Skip functionality

### 3. Authentication
- Login with demo credentials (test@example.com / password123)
- Registration form
- Input validation

### 4. Home Screen
- Greeting header
- Search functionality
- Category carousel
- Food grid with ratings & discounts

### 5. Product Detail
- High-quality image display
- Rating & reviews
- Detailed description
- Ingredients list
- Prep time & calories
- Quantity selector
- Add to cart button

### 6. Shopping Cart
- Item list with quantity controls
- Edit items
- Remove items
- Auto-calculated totals (subtotal, tax, delivery)

### 7. Checkout
- Delivery address input
- Payment method selection (4 options)
- Special instructions
- Order summary
- Place order confirmation

### 8. Orders History
- Active & completed orders
- Order status tracking
- Order timestamps
- Reorder functionality

### 9. User Profile
- Profile information display
- Editable user details
- Address management
- Logout functionality

### 10. Bottom Navigation
- Home, Cart, Orders, Profile
- Persistent cart indicator with item count

---

## 📱 Widget Library

### Buttons
```dart
PrimaryButton(label, onPressed, isLoading, isEnabled)
SecondaryButton(label, onPressed)
IconButton2(icon, onPressed, backgroundColor)
```

### Input Fields
```dart
CustomTextField(label, hint, controller, keyboardType, obscureText, validator)
SearchTextField(controller, hint, onChanged)
```

### Cards
```dart
FoodCard(food, onTap, onAddToCart)
CategoryCard(name, imageUrl, itemCount, isSelected, onTap)
```

### Lists
```dart
CartItemListTile(item, onIncrement, onDecrement, onRemove)
OrderListTile(orderId, date, status, total, itemCount, onTap)
```

### Loaders
```dart
LoadingSpinner(size, color)
FullScreenLoader(message)
ShimmerLoader(height, width)
```

### Dialogs
```dart
ConfirmationDialog(title, message, confirmText, onConfirm)
InfoDialog(title, message, buttonText, onPressed)
```

---

## 🚀 Routing & Navigation

### Named Routes
```
/splash                    → SplashScreen
/onboarding               → OnboardingScreen
/login                    → LoginScreen
/register                 → RegisterScreen
/main                     → MainTabView (Home)
/home                     → HomeScreen
/product-detail           → ProductDetailScreen
/cart                     → CartScreen
/checkout                 → CheckoutScreen
/orders                   → OrdersScreen
/profile                  → ProfileScreen
```

### Navigation Examples
```dart
// Named route
Get.toNamed(AppRoutes.productDetail, arguments: foodId);

// Back
Get.back();

// Replace
Get.offNamed(AppRoutes.home);

// Snackbar
Get.snackbar('Title', 'Message');
```

---

## 🔄 Future Backend Integration

### Migration Path (No UI Changes Needed!)

#### 1. Create API Service
```dart
// lib/services/api/api_service.dart
class ApiService {
  static const String baseUrl = 'https://api.mobikio.com/v1';
  
  Future<List<FoodModel>> getAllFoods() async {
    final response = await http.get(Uri.parse('$baseUrl/foods'));
    return (jsonDecode(response.body) as List)
        .map((food) => FoodModel.fromJson(food))
        .toList();
  }
  
  // ... other methods
}
```

#### 2. Update MockData (or Create Repository)
```dart
// Replace MockData methods with API calls
// Controllers don't need to change!
```

#### 3. Update Controllers
```dart
// Just replace data source, logic stays the same
final foods = await ApiService.getAllFoods();
// Instead of: MockData.fetchAllFoods()
```

### Why This Works
✅ Models already have `fromJson()` and `toJson()`  
✅ Controllers are independent of data source  
✅ UI only speaks to controllers  
✅ Easy mock → real API swap  

---

## 🛠 Development Setup

### Prerequisites
- Flutter SDK (3.11.4+)
- Dart SDK
- Android Studio / Xcode

### Installation
```bash
# Navigate to project
cd mobi_kio

# Install dependencies
flutter pub get

# Run app
flutter run

# For release build
flutter build apk --release  # Android
flutter build ios --release  # iOS
```

### Demo Credentials
```
Email: test@example.com
Password: password123
```

---

## 📊 Code Quality Checklist

✅ **Clean Architecture**: Clear separation of concerns  
✅ **SOLID Principles**: Single responsibility, Dependency inversion  
✅ **State Management**: GetX for reactive, observable state  
✅ **Naming Conventions**: Clear, descriptive names  
✅ **Reusability**: DRY - Don't Repeat Yourself  
✅ **Error Handling**: Try-catch in controllers  
✅ **Constants**: No magic strings/numbers  
✅ **Documentation**: Self-explanatory code  

---

## 📝 Standards & Best Practices

### File Naming
- Screens: `*_screen.dart`
- Controllers: `*_controller.dart`
- Models: `*_model.dart`
- Widgets: `app_*.dart`

### Code Organization
- One widget/class per file
- Related files in same folder
- Imports organized by package type

### State Management
- GetX for reactive state
- Observable fields with `.obs`
- Controllers auto-dispose
- Global access with `Get.find<Controller>()`

### Comment Style
```dart
/// Public API documentation
// Implementation comment
// TODO: Future enhancement
```

---

## 🎓 Learning Resources

### GetX Documentation
- [GetX Pub.dev](https://pub.dev/packages/get)
- [GetX Official Docs](https://github.com/jonataslaw/getx)

### Flutter Best Practices
- [Flutter Documentation](https://flutter.dev/docs)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)

### Design Patterns
- MVVM (Model-View-ViewModel)
- Repository Pattern (for APIs)
- Singleton Pattern (Service locator)

---

## 🐛 Troubleshooting

### Issue: Widgets not updating
**Solution**: Ensure you're using `Obx()` or `GetBuilder()` for reactive widgets

### Issue: Controllers not found
**Solution**: Initialize controllers in `AppConfig.setupControllers()` or use `Get.put()`

### Issue: Navigation not working
**Solution**: Check route names match in `AppRoutes` class

### Issue: Mock data not populating
**Solution**: Ensure `MockData.fetchData()` is called in controller `onInit()`

---

## 📞 Support & Next Steps

### Ready for Backend Integration?
1. Define your API endpoints
2. Update model `fromJson()` constructors if needed
3. Create API service class
4. Replace MockData calls with API service calls
5. Handle real error scenarios

### Frontend Enhancements
- Add image caching
- Implement offline mode
- Add animations
- Push notifications
- Advanced filtering/sorting

### Production Checklist
- [ ] Update app icons & splash
- [ ] Add privacy policy & terms
- [ ] Implement analytics
- [ ] Add crash reporting
- [ ] Optimize performance
- [ ] Add end-to-end tests

---

## 📜 License
[Your Project License]

---

## Author Notes
Built with ❤️ following Flutter & Dart best practices.
Ready for production deployment and future API integration.
