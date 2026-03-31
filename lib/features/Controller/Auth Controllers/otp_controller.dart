import 'dart:async';

import 'package:flutter/material.dart';
import 'package:framt/core/Routes/app_routes.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:get/get.dart';

enum OtpType {
  forgetPassword, // Verify Email for password reset
  signup, // Two-factor auth for signup
}

class OtpVerificationController extends GetxController {
  // ── Arguments passed via Get.toNamed ────────────────────────────────────────
  late final OtpType otpType;
  late final String email;

  // ── OTP input ────────────────────────────────────────────────────────────────
  static const int digits = 6; // Always 6 digits now
  late final List<TextEditingController> otpControllers;
  late final List<FocusNode> focusNodes;

  // ── Reactive state ──────────────────────────────────────────────────────────
  final isLoading = false.obs;
  final secondsLeft = 56.obs;

  Timer? _timer;

  // ── Getters for UI ──────────────────────────────────────────────────────────
  String get title {
    return otpType == OtpType.forgetPassword
        ? 'Verify Email'
        : 'Two-Factor Auth';
  }

  String get subtitle {
    return otpType == OtpType.forgetPassword
        ? "We've sent a 6-digit code to your email address."
        : 'Enter the 6-digit code from your authenticator app to continue.';
  }

  String get nextButtonLabel {
    return otpType == OtpType.forgetPassword ? 'Next' : 'Verify & Proceed';
  }

  // ── Lifecycle ────────────────────────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>? ?? {};

    // Get OTP type from arguments, default to forgetPassword
    otpType = args['otpType'] as OtpType? ?? OtpType.forgetPassword;
    email = args['email'] as String? ?? '';

    // Initialize controllers and focus nodes for 6 digits
    otpControllers = List.generate(digits, (_) => TextEditingController());
    focusNodes = List.generate(digits, (_) => FocusNode());

    _startTimer();
  }

  void _startTimer() {
    secondsLeft.value = 56;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsLeft.value == 0) {
        t.cancel();
      } else {
        secondsLeft.value--;
      }
    });
  }

  void resend() {
    // Clear all OTP fields
    for (final c in otpControllers) {
      c.clear();
    }
    // Focus on first field
    if (focusNodes.isNotEmpty) {
      focusNodes[0].requestFocus();
    }
    _startTimer();
    // TODO: call your resend API with email and otpType
    // api.resendOtp(email: email, type: otpType);
  }

  // ── Actions ──────────────────────────────────────────────────────────────────
  Future<void> verify() async {
    final code = otpControllers.map((c) => c.text).join();

    if (code.length < digits) {
      Get.snackbar(
        'Error',
        'Please enter all $digits digits',
        backgroundColor: AppColors.error,
        colorText: AppColors.white,
      );
      return;
    }

    isLoading.value = true;

    // TODO: Call your verification API
    // final isValid = await api.verifyOtp(
    //   email: email,
    //   code: code,
    //   type: otpType
    // );

    await Future.delayed(const Duration(seconds: 2)); // Simulate API call
    isLoading.value = false;

    // Navigate based on OTP type
    if (otpType == OtpType.forgetPassword) {
      // After email verification for password reset
      Get.toNamed(AppRoutes.createNewPassword, arguments: {'email': email});
    } else {
      // After signup 2FA verification
      // Get.offAllNamed(AppRoutes.home);
      Get.snackbar(
        'Success',
        'Account verified successfully!',
        backgroundColor: AppColors.success,
        colorText: AppColors.white,
      );
    }
  }

  void back() => Get.back();

  @override
  void onClose() {
    _timer?.cancel();
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in focusNodes) {
      f.dispose();
    }
    super.onClose();
  }
}
