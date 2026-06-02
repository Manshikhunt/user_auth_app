// lib/app/modules/signup/signup_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';
import '../../controllers/auth_controller.dart';
import '../../constants/app_colors.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E), Color(0xFF0F0F1A)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Text(
                    'Create\nAccount',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.1,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Fill your details to get started',
                    style: TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                  SizedBox(height: 16),
                  // Profile Image
                  Center(
                    child: Obx(
                      () => GestureDetector(
                        onTap: () => authController.pickImage(),
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [AppColors.primary, AppColors.secondary],
                            ),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.5),
                              width: 2,
                            ),
                            image:
                                authController
                                    .selectedImagePath
                                    .value
                                    .isNotEmpty
                                ? DecorationImage(
                                    image: FileImage(
                                      File(
                                        authController.selectedImagePath.value,
                                      ),
                                    ),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: authController.selectedImagePath.value.isEmpty
                              ? Icon(
                                  Icons.camera_alt,
                                  size: 28,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  // Glass Container for Fields
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        // Name
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Full Name',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                              SizedBox(height: 4),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: TextField(
                                  controller: authController.nameController,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                  onChanged: (v) =>
                                      authController.clearNameError(),
                                  decoration: InputDecoration(
                                    hintText: 'John Doe',
                                    hintStyle: TextStyle(
                                      color: Colors.white38,
                                      fontSize: 13,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.person_outline,
                                      color: AppColors.accent,
                                      size: 18,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                              ),
                              if (authController.nameError.value.isNotEmpty)
                                Padding(
                                  padding: EdgeInsets.only(left: 12, top: 4),
                                  child: Text(
                                    authController.nameError.value,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.error,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12),
                        // Email
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Email',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                              SizedBox(height: 4),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: TextField(
                                  controller: authController.emailController,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                  keyboardType: TextInputType.emailAddress,
                                  onChanged: (v) =>
                                      authController.clearEmailError(),
                                  decoration: InputDecoration(
                                    hintText: 'you@example.com',
                                    hintStyle: TextStyle(
                                      color: Colors.white38,
                                      fontSize: 13,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.email_outlined,
                                      color: AppColors.accent,
                                      size: 18,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                              ),
                              if (authController.emailError.value.isNotEmpty)
                                Padding(
                                  padding: EdgeInsets.only(left: 12, top: 4),
                                  child: Text(
                                    authController.emailError.value,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.error,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12),
                        // Mobile
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Mobile Number',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                              SizedBox(height: 4),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: TextField(
                                  controller: authController.mobileController,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                  keyboardType: TextInputType.phone,
                                  onChanged: (v) =>
                                      authController.clearMobileError(),
                                  decoration: InputDecoration(
                                    hintText: '9876543210',
                                    hintStyle: TextStyle(
                                      color: Colors.white38,
                                      fontSize: 13,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.phone_android_outlined,
                                      color: AppColors.accent,
                                      size: 18,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                              ),
                              if (authController.mobileError.value.isNotEmpty)
                                Padding(
                                  padding: EdgeInsets.only(left: 12, top: 4),
                                  child: Text(
                                    authController.mobileError.value,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.error,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12),
                        // Password
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Password',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                              SizedBox(height: 4),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: TextField(
                                  controller: authController.passwordController,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                  obscureText:
                                      authController.isPasswordHidden.value,
                                  onChanged: (v) =>
                                      authController.clearPasswordError(),
                                  decoration: InputDecoration(
                                    hintText: '••••••••',
                                    hintStyle: TextStyle(
                                      color: Colors.white38,
                                      fontSize: 13,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.lock_outline,
                                      color: AppColors.accent,
                                      size: 18,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        authController.isPasswordHidden.value
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color: AppColors.accent,
                                        size: 18,
                                      ),
                                      onPressed: () => authController
                                          .isPasswordHidden
                                          .toggle(),
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                              ),
                              if (authController.passwordError.value.isNotEmpty)
                                Padding(
                                  padding: EdgeInsets.only(left: 12, top: 4),
                                  child: Text(
                                    authController.passwordError.value,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.error,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12),
                        // Confirm Password
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Confirm Password',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                              SizedBox(height: 4),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: TextField(
                                  controller:
                                      authController.confirmPasswordController,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                  obscureText: authController
                                      .isConfirmPasswordHidden
                                      .value,
                                  onChanged: (v) => authController
                                      .clearConfirmPasswordError(),
                                  decoration: InputDecoration(
                                    hintText: '••••••••',
                                    hintStyle: TextStyle(
                                      color: Colors.white38,
                                      fontSize: 13,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.lock_outline,
                                      color: AppColors.accent,
                                      size: 18,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        authController
                                                .isConfirmPasswordHidden
                                                .value
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color: AppColors.accent,
                                        size: 18,
                                      ),
                                      onPressed: () => authController
                                          .isConfirmPasswordHidden
                                          .toggle(),
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                  ),
                                ),
                              ),
                              if (authController
                                  .confirmPasswordError
                                  .value
                                  .isNotEmpty)
                                Padding(
                                  padding: EdgeInsets.only(left: 12, top: 4),
                                  child: Text(
                                    authController.confirmPasswordError.value,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.error,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  // Sign Up Button
                  Obx(
                    () => Container(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: authController.isLoading.value
                            ? null
                            : () => authController.signup(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          elevation: 0,
                        ),
                        child: authController.isLoading.value
                            ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                'Sign Up',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  // Login link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account? ",
                        style: TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Text(
                          'Sign In',
                          style: TextStyle(
                            color: AppColors.accent,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
