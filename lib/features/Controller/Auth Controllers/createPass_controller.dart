import 'package:flutter/material.dart';
import 'package:framt/core/Routes/app_routes.dart';
import 'package:get/get.dart';

class CreateNewPasswordController extends GetxController {
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;
  final isLoading = false.obs;

  final passwordError = Rxn<String>();
  final confirmPasswordError = Rxn<String>();

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  void toggleConfirmPasswordVisibility() =>
      isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  bool _validate() {
    bool valid = true;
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

  Future<void> setNewPassword() async {
    if (!_validate()) return;
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2)); // TODO: replace with API
    isLoading.value = false;
    // Navigate back to login after success
    Get.offAllNamed(AppRoutes.login);
    Get.snackbar('Success', 'Password updated successfully!');
  }

  void back() => Get.back();

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
