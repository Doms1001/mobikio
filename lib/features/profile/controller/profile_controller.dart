import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/features/auth/models/user_model.dart';
import 'package:mobi_kio/services/mock/mock_data.dart';

class ProfileController extends GetxController {
  final isLoading = false.obs;
  final isSaving = false.obs;
  final user = Rx<UserModel?>(null);

  // Form controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final postalCodeController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchUserProfile();
  }

  Future<void> fetchUserProfile() async {
    isLoading(true);
    try {
      final fetchedUser = await MockData.fetchUserProfile('user_1');
      user.value = fetchedUser;
      populateFormWithUser(fetchedUser);
    } catch (e) {
      print('Error fetching profile: $e');
    } finally {
      isLoading(false);
    }
  }

  void populateFormWithUser(UserModel userData) {
    nameController.text = userData.name;
    emailController.text = userData.email;
    phoneController.text = userData.phone;
    addressController.text = userData.address;
    cityController.text = userData.city;
    postalCodeController.text = userData.postalCode;
  }

  Future<void> updateProfile() async {
    if (nameController.text.isEmpty || emailController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all required fields',
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isSaving(true);
    try {
      final updatedUser = UserModel(
        id: user.value!.id,
        name: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
        profileImageUrl: user.value!.profileImageUrl,
        address: addressController.text,
        city: cityController.text,
        postalCode: postalCodeController.text,
        isVerified: user.value!.isVerified,
      );

      final success = await MockData.updateUserProfile(updatedUser);

      if (success) {
        user.value = updatedUser;
        Get.snackbar('Success', 'Profile updated successfully',
            snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to update profile: $e',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isSaving(false);
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    cityController.dispose();
    postalCodeController.dispose();
    super.onClose();
  }
}
