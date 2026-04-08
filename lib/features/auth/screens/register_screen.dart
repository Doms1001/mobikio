import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobi_kio/features/auth/controller/auth_controller.dart';
import 'package:mobi_kio/core/theme/app_colors.dart';
import 'package:mobi_kio/core/theme/app_text_styles.dart';
import 'package:mobi_kio/core/theme/app_theme.dart';
import 'package:mobi_kio/widgets/buttons/app_buttons.dart';
import 'package:mobi_kio/widgets/inputs/app_inputs.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late AuthController _authController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _authController = Get.find<AuthController>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(Icons.arrow_back, color: AppColors.black),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacing20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create Account',
                style: AppTextStyles.heading1,
              ),
              const SizedBox(height: 8),
              Text(
                'Join us for amazing food experiences',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppTheme.spacing32),
              // Name
              CustomTextField(
                label: 'Full Name',
                hint: 'Enter your full name',
                controller: _authController.nameController.value,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Name is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppTheme.spacing20),
              // Email
              CustomTextField(
                label: 'Email Address',
                hint: 'Enter your email',
                controller: _authController.registerEmailController.value,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Email is required';
                  }
                  if (!value!.contains('@')) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppTheme.spacing20),
              // Phone
              CustomTextField(
                label: 'Phone Number',
                hint: 'Enter your phone number',
                controller: _authController.phoneController.value,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Phone number is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppTheme.spacing20),
              // Password
              CustomTextField(
                label: 'Password',
                hint: 'Create a password',
                controller: _authController.registerPasswordController.value,
                obscureText: true,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Password is required';
                  }
                  if (value!.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppTheme.spacing32),
              // Register Button
              Obx(
                () => PrimaryButton(
                  label: 'Create Account',
                  isLoading: _authController.isLoading.value,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _authController.register(
                        _authController.nameController.value.text,
                        _authController.registerEmailController.value.text,
                        _authController.registerPasswordController.value.text,
                        _authController.phoneController.value.text,
                      );
                    }
                  },
                ),
              ),
              const SizedBox(height: AppTheme.spacing20),
              // Terms
              Text(
                'By creating an account, you agree to our Terms of Service and Privacy Policy',
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppTheme.spacing32),
              // Sign In Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: AppTextStyles.bodyMedium,
                  ),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Text(
                      'Sign In',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
