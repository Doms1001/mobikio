import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/features/profile/controller/profile_controller.dart';
import 'package:mobi_kio/features/auth/controller/auth_controller.dart';
import 'package:mobi_kio/core/theme/app_colors.dart';
import 'package:mobi_kio/core/theme/app_text_styles.dart';
import 'package:mobi_kio/core/theme/app_theme.dart';
import 'package:mobi_kio/widgets/buttons/app_buttons.dart';
import 'package:mobi_kio/widgets/inputs/app_inputs.dart';
import 'package:mobi_kio/widgets/loaders/app_loaders.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late ProfileController _profileController;

  @override
  void initState() {
    super.initState();
    _profileController = Get.put(ProfileController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Obx(
          () => _profileController.isLoading.value
              ? const FullScreenLoader(message: 'Loading profile...')
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(AppTheme.spacing16),
                  child: Column(
                    children: [
                      // Profile Header
                      Center(
                        child: Column(
                          children: [
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: const Icon(
                                Icons.person,
                                size: 50,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _profileController.user.value?.name ?? 'User',
                              style: AppTextStyles.heading2,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _profileController.user.value?.email ?? '',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppTheme.spacing32),
                      // Account Settings
                      Text(
                        'Account Settings',
                        style: AppTextStyles.heading3,
                        textAlign: TextAlign.left,
                      ),
                      const SizedBox(height: AppTheme.spacing16),
                      Form(
                        child: Column(
                          children: [
                            CustomTextField(
                              label: 'Full Name',
                              hint: 'Enter your name',
                              controller:
                                  _profileController.nameController,
                            ),
                            const SizedBox(
                                height: AppTheme.spacing16),
                            CustomTextField(
                              label: 'Email',
                              hint: 'Enter your email',
                              controller:
                                  _profileController.emailController,
                              keyboardType:
                                  TextInputType.emailAddress,
                            ),
                            const SizedBox(
                                height: AppTheme.spacing16),
                            CustomTextField(
                              label: 'Phone',
                              hint: 'Enter your phone',
                              controller:
                                  _profileController.phoneController,
                              keyboardType: TextInputType.phone,
                            ),
                            const SizedBox(
                                height: AppTheme.spacing16),
                            CustomTextField(
                              label: 'Address',
                              hint: 'Enter your address',
                              controller: _profileController
                                  .addressController,
                            ),
                            const SizedBox(
                                height: AppTheme.spacing16),
                            CustomTextField(
                              label: 'City',
                              hint: 'Enter your city',
                              controller: _profileController
                                  .cityController,
                            ),
                            const SizedBox(
                                height: AppTheme.spacing16),
                            CustomTextField(
                              label: 'Postal Code',
                              hint: 'Enter your postal code',
                              controller: _profileController
                                  .postalCodeController,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppTheme.spacing24),
                      // Update Button
                      Obx(
                        () => PrimaryButton(
                          label: 'Update Profile',
                          isLoading:
                              _profileController.isSaving.value,
                          onPressed: () {
                            _profileController.updateProfile();
                          },
                        ),
                      ),
                      const SizedBox(height: AppTheme.spacing16),
                      // Logout Button
                      SecondaryButton(
                        label: 'Logout',
                        onPressed: () {
                          Get.find<AuthController>().logout();
                        },
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
