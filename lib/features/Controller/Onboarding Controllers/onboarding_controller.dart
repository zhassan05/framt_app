import 'package:flutter/material.dart';
import 'package:framt/core/Routes/app_routes.dart';
import 'package:framt/core/utils/app_strings.dart';
import 'package:framt/features/model/onboarding_model.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  // ── PageController ─────────────────────────────────────────────────────────
  final pageController = PageController();

  // ── Reactive state ─────────────────────────────────────────────────────────
  final currentPage = 0.obs;

  // ── Page data ──────────────────────────────────────────────────────────────
  final List<OnboardingPageModel> pages = const [
    OnboardingPageModel(
      title: 'Welcome to FRAMT',
      subtitle: 'Experience the next generation of\npremium digital services.',
      buttonLabel: 'Next',
      image: onboarding1,
    ),
    OnboardingPageModel(
      title: 'Secure & Private',
      subtitle: 'Your data is protected with enterprise-\ngrade security.',
      buttonLabel: 'Next',
      image: onboarding2,
    ),
    OnboardingPageModel(
      title: 'Seamless Access',
      subtitle: 'Connect from anywhere, anytime with\nlightning speed.',
      buttonLabel: 'Get Started',
      image: onboarding3,
    ),
  ];

  // ── Computed helpers ───────────────────────────────────────────────────────
  bool get isLastPage => currentPage.value == pages.length - 1;

  OnboardingPageModel get activePage => pages[currentPage.value];

  // ── Actions ────────────────────────────────────────────────────────────────

  void onPageChanged(int index) => currentPage.value = index;

  void next() {
    if (!isLastPage) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }

  void skip() {
    pageController.jumpToPage(pages.length - 1);
  }

  // ── Lifecycle ──────────────────────────────────────────────────────────────

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
