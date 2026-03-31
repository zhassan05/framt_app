import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:framt/UI/widgets/Common/app_button.dart';
import 'package:framt/core/theme/appText_styles.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:framt/core/utils/screen_utils.dart';
import 'package:framt/features/Controller/Onboarding%20Controllers/onboarding_controller.dart';
import 'package:framt/features/model/onboarding_model.dart';
import 'package:get/get.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ── PageView ────────────────────────────────────────────────────────
          PageView.builder(
            controller: controller.pageController,
            itemCount: controller.pages.length,
            onPageChanged: controller.onPageChanged,
            itemBuilder: (_, i) =>
                _OnboardingPageContent(page: controller.pages[i]),
          ),

          // ── Skip button ─────────────────────────────────────────────────────
          Positioned(
            top: MediaQuery.of(context).padding.top + 12.h,
            right: ScreenUtils.md,
            child: Obx(
              () => AnimatedOpacity(
                opacity: controller.isLastPage ? 0 : 1,
                duration: const Duration(milliseconds: 200),
                child: TextButton(
                  onPressed: controller.skip,
                  child: Text(
                    'Skip',
                    style: AppTextStyles.bodyLG.copyWith(
                      color: AppColors.headingText,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Bottom bar: dots + button ────────────────────────────────────────
          Positioned(
            left: ScreenUtils.authHorizontalMargin,
            right: ScreenUtils.authHorizontalMargin,
            bottom: ScreenUtils.authBottomMargin + 20.h,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Dot indicators
                Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      controller.pages.length,
                      (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                        width: i == controller.currentPage.value ? 24.w : 8.w,
                        height: 8.h,
                        decoration: BoxDecoration(
                          color: i == controller.currentPage.value
                              ? AppColors.primary
                              : AppColors.disabledSurface,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: ScreenUtils.vXl),

                // Primary button
                Obx(
                  () => AppButton(
                    text: controller.isLastPage
                        ? 'Get Started'
                        : controller
                              .pages[controller.currentPage.value]
                              .buttonLabel,
                    onPressed: controller.next,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Single page content  (StatelessWidget — no controller needed here)
// ─────────────────────────────────────────────────────────────────────────────

class _OnboardingPageContent extends StatelessWidget {
  final OnboardingPageModel page;

  const _OnboardingPageContent({required this.page});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtils.authHorizontalMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: topPadding + 56.h),

          // Illustration
          Expanded(
            child: Center(child: _IllustrationPlaceholder(image: page.image)),
          ),

          SizedBox(height: ScreenUtils.vXl),

          // Title
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.headingMD.copyWith(
              color: AppColors.headingText,
            ),
          ),

          SizedBox(height: ScreenUtils.vSm),

          // Subtitle
          Text(
            page.subtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLG.copyWith(color: AppColors.bodyText),
          ),

          // Reserve space for the bottom bar
          SizedBox(height: 140.h),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Illustration placeholder — swap for Image.asset / Lottie / SVG
// ─────────────────────────────────────────────────────────────────────────────

class _IllustrationPlaceholder extends StatelessWidget {
  final String image;

  const _IllustrationPlaceholder({required this.image});

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, width: 440.w, height: 293.h, fit: BoxFit.contain);
  }
}
