import 'package:flutter/material.dart';
import 'package:framt/core/Routes/app_routes.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  // ── Form controllers ────────────────────────────────────────────────────────
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // ── Reactive state ──────────────────────────────────────────────────────────
  final isPasswordVisible = false.obs;
  final rememberMe = false.obs;
  final isLoading = false.obs;

  // ── Errors ──────────────────────────────────────────────────────────────────
  final emailError = Rxn<String>();
  final passwordError = Rxn<String>();

  // ── Toggles ─────────────────────────────────────────────────────────────────
  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  void toggleRememberMe(bool? value) => rememberMe.value = value ?? false;

  // ── Validation ───────────────────────────────────────────────────────────────
  bool _validate() {
    bool valid = true;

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

    if (passwordController.text.isEmpty) {
      passwordError.value = 'Password is required';
      valid = false;
    } else {
      passwordError.value = null;
    }

    return valid;
  }

  // ── Actions ──────────────────────────────────────────────────────────────────
  Future<void> signIn() async {
    if (!_validate()) return;
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;
    // TODO: navigate to home or 2FA depending on account settings
    // Get.toNamed(
    //   AppRoutes.twoFactorAuth,
    //   arguments: {'email': emailController.text.trim()},
    // );
  }

  void signInWithGoogle() {
    // TODO: implement Google sign-in
  }

  void signInWithApple() {
    // TODO: implement Apple sign-in
  }

  void goToForgotPassword() => Get.toNamed(AppRoutes.forgotPassword);

  void goToSignUp() => Get.toNamed(AppRoutes.signup);

  // ── Lifecycle ────────────────────────────────────────────────────────────────
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
