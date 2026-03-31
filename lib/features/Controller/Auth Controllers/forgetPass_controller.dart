import 'package:flutter/material.dart';
import 'package:framt/core/Routes/app_routes.dart';
import 'package:framt/features/Controller/Auth%20Controllers/otp_controller.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  final emailController = TextEditingController();

  final isLoading = false.obs;
  final emailError = Rxn<String>();

  bool _validate() {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      emailError.value = 'Email is required';
      return false;
    } else if (!GetUtils.isEmail(email)) {
      emailError.value = 'Enter a valid email';
      return false;
    }
    emailError.value = null;
    return true;
  }

  Future<void> next() async {
    if (!_validate()) return;
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2)); // TODO: replace with API
    isLoading.value = false;
    Get.toNamed(
      AppRoutes.otpVerification,
      arguments: {
        'otpType': OtpType.forgetPassword,
        'email': emailController.text.trim(),
      },
    );
  }

  void back() => Get.back();

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
