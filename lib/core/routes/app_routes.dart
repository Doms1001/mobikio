import 'package:get/get.dart';
import 'package:mobi_kio/features/splash/screens/splash_screen.dart';
import 'package:mobi_kio/features/onboarding/screens/onboarding_screen.dart';
import 'package:mobi_kio/features/auth/screens/login_screen.dart';
import 'package:mobi_kio/features/auth/screens/register_screen.dart';
import 'package:mobi_kio/features/navigation/screens/main_tab_view.dart';
import 'package:mobi_kio/features/home/screens/home_screen.dart';
import 'package:mobi_kio/features/product/screens/product_detail_screen.dart';
import 'package:mobi_kio/features/cart/screens/cart_screen.dart';
import 'package:mobi_kio/features/checkout/screens/checkout_screen.dart';
import 'package:mobi_kio/features/orders/screens/orders_screen.dart';
import 'package:mobi_kio/features/profile/screens/profile_screen.dart';

class AppRoutes {
  // Route Names
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String mainTabView = '/main';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orders = '/orders';
  static const String profile = '/profile';

  static List<GetPage> pages = [
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
      transition: Transition.fade,
    ),
    GetPage(
      name: onboarding,
      page: () => const OnboardingScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: login,
      page: () => const LoginScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: register,
      page: () => const RegisterScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: mainTabView,
      page: () => const MainTabView(),
      transition: Transition.fade,
    ),
    GetPage(
      name: home,
      page: () => const HomeScreen(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: productDetail,
      page: () => const ProductDetailScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: cart,
      page: () => const CartScreen(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: checkout,
      page: () => const CheckoutScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: orders,
      page: () => const OrdersScreen(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: profile,
      page: () => const ProfileScreen(),
      transition: Transition.noTransition,
    ),
  ];

  // Initial Route
  static String initialRoute = splash;
}
