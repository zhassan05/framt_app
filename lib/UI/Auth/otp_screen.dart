import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/authBack_Next.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/otp_row.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/resend_timerText.dart';
import 'package:framt/UI/widgets/Common/screens_scaffold.dart';
import 'package:framt/core/theme/appText_styles.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:framt/core/utils/screen_utils.dart';
import 'package:framt/features/Controller/Auth%20Controllers/otp_controller.dart';
import 'package:get/get.dart';

class OtpVerificationView extends GetView<OtpVerificationController> {
  const OtpVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Heading ────────────────────────────────────────────────────────
          Text(
            controller.title,
            style: AppTextStyles.headingMD.copyWith(
              color: AppColors.headingText,
            ),
          ),
          SizedBox(height: ScreenUtils.vXs),
          Text(
            controller.subtitle,
            style: AppTextStyles.bodyMD.copyWith(color: AppColors.bodyText),
          ),

          SizedBox(height: ScreenUtils.vXxl),

          // ── OTP boxes (always 6) ───────────────────────────────────────────
          OtpInputRow(
            controllers: controller.otpControllers,
            focusNodes: controller.focusNodes,
          ),

          SizedBox(height: ScreenUtils.vMd),

          // ── Resend timer ───────────────────────────────────────────────────
          Center(
            child: Obx(
              () => controller.secondsLeft.value > 0
                  ? ResendTimerText(secondsLeft: controller.secondsLeft.value)
                  : GestureDetector(
                      onTap: controller.resend,
                      child: Text(
                        'Resend code',
                        style: AppTextStyles.labelLG.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
            ),
          ),

          SizedBox(height: 540.h),

          // ── Back + Verify ──────────────────────────────────────────────────
          Obx(
            () => AuthBackNextRow(
              onBack: controller.back,
              onNext: controller.verify,
              nextLabel: controller.nextButtonLabel,
              isLoading: controller.isLoading.value,
            ),
          ),
        ],
      ),
    );
  }
}
