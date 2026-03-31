import 'package:flutter/material.dart';
import 'package:framt/core/Routes/app_routes.dart';
import 'package:framt/features/Controller/Auth%20Controllers/otp_controller.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  // ── Form controllers ────────────────────────────────────────────────────────
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // ── Reactive state ──────────────────────────────────────────────────────────
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;
  final isLoading = false.obs;

  // ── Errors ──────────────────────────────────────────────────────────────────
  final fullNameError = Rxn<String>();
  final phoneError = Rxn<String>();
  final emailError = Rxn<String>();
  final passwordError = Rxn<String>();
  final confirmPasswordError = Rxn<String>();

  // ── Toggles ─────────────────────────────────────────────────────────────────
  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  void toggleConfirmPasswordVisibility() =>
      isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  // ── Validation ───────────────────────────────────────────────────────────────
  bool _validate() {
    bool valid = true;

    fullNameError.value = fullNameController.text.trim().isEmpty
        ? 'Full name is required'
        : null;
    if (fullNameError.value != null) valid = false;

    phoneError.value = phoneController.text.trim().isEmpty
        ? 'Phone number is required'
        : null;
    if (phoneError.value != null) valid = false;

    final email = emailController.text.trim();
    if (email.isEmpty) {
      emailError.value = 'Email is required';
      valid = false;
    } else if (!GetUtils.isEmail(email)) {
      emailError.value = 'Enter a valid email';
      valid = false;
    } else {
      emailError.value = null;
    }

    final pw = passwordController.text;
    if (pw.isEmpty) {
      passwordError.value = 'Password is required';
      valid = false;
    } else if (pw.length < 8) {
      passwordError.value = 'Must be at least 8 characters';
      valid = false;
    } else {
      passwordError.value = null;
    }

    if (confirmPasswordController.text != pw) {
      confirmPasswordError.value = 'Passwords do not match';
      valid = false;
    } else {
      confirmPasswordError.value = null;
    }

    return valid;
  }

  // ── Actions ──────────────────────────────────────────────────────────────────
  Future<void> createAccount() async {
    if (!_validate()) return;
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2)); // TODO: replace with API
    isLoading.value = false;
    // Navigate to OTP verification
    Get.toNamed(
      AppRoutes.otpVerification,
      arguments: {
        'email': emailController.text.trim(),
        'otpType': OtpType.signup,
      },
    );
  }

  void signInWithGoogle() {
    // TODO: implement Google sign-in
  }

  void signInWithApple() {
    // TODO: implement Apple sign-in
  }

  void goToLogin() => Get.toNamed(AppRoutes.login);

  // ── Lifecycle ────────────────────────────────────────────────────────────────
  @override
  void onClose() {
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
