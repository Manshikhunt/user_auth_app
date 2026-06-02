import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../services/storage_service.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  // Make controllers reactive and lazy loaded
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var isLoading = false.obs;
  var selectedImagePath = ''.obs;
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  // Validation errors
  var nameError = ''.obs;
  var emailError = ''.obs;
  var mobileError = ''.obs;
  var passwordError = ''.obs;
  var confirmPasswordError = ''.obs;

  final ImagePicker _picker = ImagePicker();

  // Clear validation on input change
  void clearNameError() => nameError.value = '';
  void clearEmailError() => emailError.value = '';
  void clearMobileError() => mobileError.value = '';
  void clearPasswordError() => passwordError.value = '';
  void clearConfirmPasswordError() => confirmPasswordError.value = '';

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImagePath.value = image.path;
    }
  }

  bool validateSignup() {
    bool isValid = true;

    // Name validation
    if (nameController.text.trim().isEmpty) {
      nameError.value = 'Full name is required';
      isValid = false;
    } else if (nameController.text.trim().length < 3) {
      nameError.value = 'Name must be at least 3 characters';
      isValid = false;
    } else {
      nameError.value = '';
    }

    // Email validation
    if (emailController.text.trim().isEmpty) {
      emailError.value = 'Email is required';
      isValid = false;
    } else if (!GetUtils.isEmail(emailController.text.trim())) {
      emailError.value = 'Enter a valid email address';
      isValid = false;
    } else {
      emailError.value = '';
    }

    // Mobile validation
    if (mobileController.text.trim().isEmpty) {
      mobileError.value = 'Mobile number is required';
      isValid = false;
    } else if (mobileController.text.trim().length < 10) {
      mobileError.value = 'Enter a valid 10-digit mobile number';
      isValid = false;
    } else {
      mobileError.value = '';
    }

    // Password validation
    if (passwordController.text.trim().isEmpty) {
      passwordError.value = 'Password is required';
      isValid = false;
    } else if (passwordController.text.trim().length < 6) {
      passwordError.value = 'Password must be at least 6 characters';
      isValid = false;
    } else {
      passwordError.value = '';
    }

    // Confirm password validation
    if (confirmPasswordController.text.trim().isEmpty) {
      confirmPasswordError.value = 'Please confirm your password';
      isValid = false;
    } else if (passwordController.text.trim() !=
        confirmPasswordController.text.trim()) {
      confirmPasswordError.value = 'Passwords do not match';
      isValid = false;
    } else {
      confirmPasswordError.value = '';
    }

    // Image validation
    if (selectedImagePath.value.isEmpty) {
      Get.snackbar(
        'Photo Required',
        'Please select a profile picture',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
      isValid = false;
    }

    return isValid;
  }

  bool validateLogin() {
    bool isValid = true;

    if (emailController.text.trim().isEmpty) {
      emailError.value = 'Email is required';
      isValid = false;
    } else if (!GetUtils.isEmail(emailController.text.trim())) {
      emailError.value = 'Enter a valid email';
      isValid = false;
    } else {
      emailError.value = '';
    }

    if (passwordController.text.trim().isEmpty) {
      passwordError.value = 'Password is required';
      isValid = false;
    } else {
      passwordError.value = '';
    }

    return isValid;
  }

  Future<void> signup() async {
    if (!validateSignup()) return;

    if (_storage.emailExists(emailController.text.trim())) {
      emailError.value = 'Email already registered';
      return;
    }

    isLoading.value = true;

    try {
      final savedImagePath = await _storage.saveImage(
        XFile(selectedImagePath.value),
      );
      final user = UserModel(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        mobile: mobileController.text.trim(),
        password: passwordController.text.trim(),
        imagePath: savedImagePath,
      );
      await _storage.saveUser(user.toMap());
      Get.snackbar(
        'Success!',
        'Account created successfully! Please login.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      clearFields();
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> login() async {
    if (!validateLogin()) return;

    isLoading.value = true;

    try {
      final user = _storage.getUserByEmail(emailController.text.trim());
      if (user != null && user['password'] == passwordController.text.trim()) {
        _storage.setSession(emailController.text.trim());
        Get.snackbar(
          'Welcome!',
          'Login successful',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offAllNamed('/home');
      } else {
        Get.snackbar(
          'Login Failed',
          'Invalid email or password',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Login failed. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    _storage.clearSession();
    clearFields();
    Get.offAllNamed('/login');
  }

  void clearFields() {
    nameController.clear();
    emailController.clear();
    mobileController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    selectedImagePath.value = '';
    nameError.value = '';
    emailError.value = '';
    mobileError.value = '';
    passwordError.value = '';
    confirmPasswordError.value = '';
  }
}
