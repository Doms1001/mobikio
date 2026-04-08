import 'package:get/get.dart';
import 'package:mobi_kio/features/auth/models/user_model.dart';
import 'package:mobi_kio/core/routes/app_routes.dart';
import 'package:mobi_kio/services/mock/mock_data.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {
  final isLoading = false.obs;
  final user = Rx<UserModel?>(null);
  final isAuthenticated = false.obs;

  // Login form
  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  // Register form
  final nameController = TextEditingController().obs;
  final registerEmailController = TextEditingController().obs;
  final registerPasswordController = TextEditingController().obs;
  final phoneController = TextEditingController().obs;

  @override
  void onInit() {
    super.onInit();
    checkAuthStatus();
  }

  void checkAuthStatus() {
    // Simulate checking if user is logged in
    isAuthenticated.value = false;
  }

  Future<void> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading(true);
    try {
      final loggedInUser = await MockData.login(email, password);
      if (loggedInUser != null) {
        user.value = loggedInUser;
        isAuthenticated.value = true;
        Get.offAllNamed(AppRoutes.mainTabView);
      } else {
        Get.snackbar('Error', 'Invalid email or password',
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar('Error', 'Login failed: $e',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }

  Future<void> register(
      String name, String email, String password, String phone) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty || phone.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading(true);
    try {
      final newUser = await MockData.register(name, email, password, phone);
      user.value = newUser;
      isAuthenticated.value = true;
      Get.offAllNamed(AppRoutes.mainTabView);
    } catch (e) {
      Get.snackbar('Error', 'Registration failed: $e',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }

  Future<void> logout() async {
    isLoading(true);
    try {
      await MockData.logout();
      user.value = null;
      isAuthenticated.value = false;
      emailController.value.clear();
      passwordController.value.clear();
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      Get.snackbar('Error', 'Logout failed: $e',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading(false);
    }
  }

  @override
  void onClose() {
    emailController.value.dispose();
    passwordController.value.dispose();
    nameController.value.dispose();
    registerEmailController.value.dispose();
    registerPasswordController.value.dispose();
    phoneController.value.dispose();
    super.onClose();
  }
}


