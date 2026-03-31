import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/authBack_Next.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/auth_headers.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/auth_textfield.dart';
import 'package:framt/UI/widgets/Common/screens_scaffold.dart';
import 'package:framt/core/utils/screen_utils.dart';
import 'package:framt/features/Controller/Auth%20Controllers/forgetPass_controller.dart';
import 'package:get/get.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Heading ────────────────────────────────────────────────────────
          AuthHeaders(
            mainText: 'Forget Password',
            subText:
                "Enter your email and we'll send you a link to reset your password.",
          ),

          SizedBox(height: ScreenUtils.vXl),

          // ── Email ──────────────────────────────────────────────────────────
          Obx(
            () => AuthTextField(
              label: 'Email*',
              hint: 'Enter your email',
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              errorText: controller.emailError.value,
            ),
          ),

          SizedBox(height: 570.h),
          // ── Back + Next ────────────────────────────────────────────────────
          Obx(
            () => AuthBackNextRow(
              onBack: controller.back,
              onNext: controller.next,
              isLoading: controller.isLoading.value,
            ),
          ),
        ],
      ),
    );
  }
}
