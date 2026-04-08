# Mobikio - Quick Setup & Testing Guide

## 🚀 Quick Start (2 minutes)

### 1. Install Dependencies
```bash
cd mobi_kio
flutter pub get
```

### 2. Run the App
```bash
flutter run
```

### 3. Test Demo Flow

#### Test Flow 1: Browse & Order
1. **Splash Screen** - Waits 3 seconds, auto-navigates
2. **Onboarding** - Go through 3 screens, click "Get Started"
3. **Login Screen** - Use demo credentials:
   - Email: `test@example.com`
   - Password: `password123`
4. **Home Screen** - Browse foods by category
5. **Product Detail** - Tap any food, adjust quantity, add to cart
6. **Cart Screen** - Review items, proceed to checkout
7. **Checkout Screen** - Fill address, select payment, place order
8. **Redirect to Home** - Order confirmed!

#### Test Flow 2: Profile & Orders
1. After login, tap **Profile** tab
2. Edit user information
3. Click **Update Profile**
4. Tap **Orders** tab to see order history
5. Tap any order to see details

#### Test Flow 3: Multiple Items
1. Home screen → tap different categories
2. Add multiple items from different categories
3. Go to Cart → see all items
4. Adjust quantities, remove items
5. See totals update automatically

---

## 📋 Feature Testing Checklist

### Authentication
- [ ] Login with correct credentials works
- [ ] Invalid credentials show error
- [ ] Register new user works
- [ ] Navigate between login/register

### Home Screen
- [ ] Categories load and display
- [ ] Filter by category works
- [ ] Search functionality works
- [ ] Food cards display correctly
- [ ] Cart indicator shows count

### Product Detail
- [ ] Product image loads
- [ ] Details display (rating, price, ingredients)
- [ ] Quantity increase/decrease works
- [ ] Add to cart works
- [ ] Auto-discount calculation correct

### Cart
- [ ] Items persist when navigating
- [ ] Quantity changes update total
- [ ] Remove item works
- [ ] Auto-calculations correct (subtotal, tax, delivery total)
- [ ] Empty cart shows message

### Checkout
- [ ] Address input works
- [ ] Payment method selection works
- [ ] Special instructions input works
- [ ] Order summary accurate
- [ ] Place order works

### Orders
- [ ] Order list displays
- [ ] Order status shows correctly
- [ ] Order details visible
- [ ] Order date formatted correctly

### Navigation
- [ ] Bottom tab navigation works
- [ ] Cart item count updates
- [ ] All routes accessible
- [ ] Back navigation works

---

## 🎨 Testing Different Scenarios

### Scenario 1: First Time User
1. Run app (fresh install)
2. Complete onboarding
3. Register new account
4. Place first order

### Scenario 2: Returning User
1. Login with existing credentials
2. Browse home
3. Add items to cart
4. Complete purchase

### Scenario 3: Edge Cases
- Empty search results
- Very long food names/descriptions
- Discount price lower than original
- Large quantity inputs
- Multiple items with same product

### Scenario 4: State Persistence
1. Add items to cart
2. Navigate to different screens
3. Return to cart (items should persist)
4. Logout (cart clears after)

---

## 🔧 Development Tips

### Debug Mode
```bash
flutter run -verbose  # Verbose logging
flutter run --debug   # Debug mode (default)
```

### Release Mode
```bash
flutter run --release # Release mode
```

### Hot Reload
- Press `R` in terminal to hot reload
- Press `r` for hot restart

### View Widget Tree
```dart
debugDumpApp();  // Prints widget tree
```

### Performance Profiling
```bash
flutter run --profile  # Profile mode
```

---

## 📊 Mock Data Details

### Available Foods (13 items)
**Burgers (4)**
- Classic Burger ($8.99 → $7.49)
- Cheese Deluxe ($10.99)
- Spicy Inferno ($9.99 → $8.49)
- Veggie Supreme ($7.99)

**Pizza (3)**
- Margherita ($11.99 → $9.99)
- Pepperoni Feast ($12.99)
- Vegetarian Pizza ($10.99 → $8.99)

**Salads (2)**
- Caesar Salad ($7.99)
- Greek Salad ($8.99 → $7.49)

**Desserts (2)**
- Chocolate Cake ($4.99)
- Strawberry Cheesecake ($5.99 → $4.99)

**Beverages (2)**
- Iced Coffee ($3.99)
- Fresh Orange Juice ($3.49 → $2.99)

### Mock User Account
```
Name: John Doe
Email: test@example.com
Phone: +44 7964 123456
Address: 123 Main Street
City: London
Postal Code: SW1A 1AA
```

### Sample Orders
- 2 completed orders in history
- Various items and statuses
- Realistic pricing with tax & delivery

---

## 🎯 Feature Showcases

### Dynamic Cart Counter
```dart
// Displays item count in home screen
// Updates globally in real-time
Stack(
  children: [
    IconButton(icon: Icon(Icons.shopping_cart)),
    if (Get.find<CartController>().itemCount > 0)
      Positioned(
        child: Container(
          child: Text(itemCount.toString()),
        ),
      ),
  ],
)
```

### Reactive UI Updates
```dart
// Everything updates automatically with Obx
Obx(() => Text(
  AppUtils.formatPrice(_cartController.total)
))
```

### Product Discounts
```dart
// Automatic discount calculation
if (food.discountedPrice != null)
  Container(
    child: Text(
      '-${AppUtils.calculateDiscountPercentage(
        food.price, 
        food.discountedPrice!
      )}%',
    ),
  )
```

---

## 🐛 Common Testing Issues & Solutions

| Issue | Solution |
|-------|----------|
| Buttons not responding | Check if controller is initialized |
| Data not updating | Ensure using `Obx()` for reactive widgets |
| Navigation loop | Clear previous routes with `Get.offNamed()` |
| Cart items disappear | Items clear on logout (by design) |
| Images not showing | Check asset paths in mock_data.dart |

---

## 📈 Performance Metrics

### Expected Performance
- **Splash Screen**: 1ms
- **Onboarding Load**: <100ms
- **Home Screen Load**: ~800ms (simulated API delay)
- **Product Detail Load**: ~800ms (simulated API delay)
- **Cart Operations**: <50ms
- **Checkout**: <50ms

All delays are simulated with `Future.delayed(mockDelay)` to mimic real API calls.

---

##  Next Steps for Backend Integration

1. **Identify API Endpoints**
   - GET /foods
   - GET /categories
   - POST /orders
   - GET /orders/:id
   - PUT /users/profile
   - etc.

2. **Create API Service**
   ```dart
   // lib/services/api/api_service.dart
   class ApiService {
     final Dio _dio = Dio();
     
     Future<List<FoodModel>> getAllFoods() async {
       try {
         final response = await _dio.get('/foods');
         return (response.data as List)
             .map((f) => FoodModel.fromJson(f))
             .toList();
       } catch (e) {
         // Handle error
       }
     }
   }
   ```

3. **Update Controllers**
   ```dart
   // Instead of: await MockData.fetchAllFoods()
   // Use: await ApiService().getAllFoods()
   ```

4. **Add Error Handling**
   ```dart
   try {
     final foods = await apiService.getAllFoods();
     foods.value = foods;
   } catch (e) {
     isLoading.value = false;
     Get.snackbar('Error', 'Failed to load foods');
   }
   ```

---

## 🎓 Key Learnings

### GetX Concepts Used
- **Obs**: Reactive observable fields
- **GetxController**: State management base class
- **Obx**: Widget that rebuilds on observable changes
- **Get.put()**: Dependency injection
- **Get.find()**: Access injected dependencies
- **Get.snackbar()**: Toast notifications
- **Named Routes**: Navigation management

### Flutter Best Practices
- Const constructors for performance
- Proper key management
- Safe null handling
- Responsive layouts
- Proper state lifecycle
- Error boundaries

### Architecture Patterns
- MVVM (Model-View-ViewModel)
- Repository pattern ready
- Dependency injection
- Service locator pattern
- Observable pattern

---

## 📞 Support

For issues or questions:
1. Check ARCHITECTURE_GUIDE.md for detailed docs
2. Review specific feature controllers
3. Check mock_data.dart for data structure
4. Examine widget implementation

---

**Happy Coding! 🚀**
