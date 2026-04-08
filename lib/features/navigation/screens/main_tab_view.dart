import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/common/color_extension.dart';
import 'package:mobi_kio/features/home/screens/home_screen.dart';
import 'package:mobi_kio/features/cart/screens/cart_screen.dart';
import 'package:mobi_kio/features/orders/screens/orders_screen.dart';
import 'package:mobi_kio/features/profile/screens/profile_screen.dart';
import 'package:mobi_kio/features/navigation/controller/navigation_controller.dart';

class MainTabView extends StatelessWidget {
  const MainTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NavigationController>(
      builder: (controller) {
        return Scaffold(
          body: IndexedStack(
            index: controller.selectedTabIndex.value,
            children: const [
              HomeScreen(),
              CartScreen(),
              OrdersScreen(),
              ProfileScreen(),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: TColor.white,
            currentIndex: controller.selectedTabIndex.value,
            onTap: (index) => controller.changeTab(index),
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.home_outlined,
                  color: controller.selectedTabIndex.value == 0
                      ? TColor.primary
                      : TColor.grey,
                ),
                activeIcon: Icon(Icons.home, color: TColor.primary),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.shopping_cart_outlined,
                  color: controller.selectedTabIndex.value == 1
                      ? TColor.primary
                      : TColor.grey,
                ),
                activeIcon: Icon(Icons.shopping_cart, color: TColor.primary),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.receipt_outlined,
                  color: controller.selectedTabIndex.value == 2
                      ? TColor.primary
                      : TColor.grey,
                ),
                activeIcon: Icon(Icons.receipt, color: TColor.primary),
                label: 'Orders',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.person_outline,
                  color: controller.selectedTabIndex.value == 3
                      ? TColor.primary
                      : TColor.grey,
                ),
                activeIcon: Icon(Icons.person, color: TColor.primary),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}









