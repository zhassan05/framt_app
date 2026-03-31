import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/auth_headers.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/auth_textfield.dart';
import 'package:framt/UI/widgets/Common/app_button.dart';
import 'package:framt/UI/widgets/Common/screens_scaffold.dart';
import 'package:framt/core/theme/appText_styles.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:framt/core/utils/screen_utils.dart';
import 'package:framt/features/Controller/Auth%20Controllers/createPass_controller.dart';
import 'package:get/get.dart';

class CreateNewPasswordView extends GetView<CreateNewPasswordController> {
  const CreateNewPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Heading ────────────────────────────────────────────────────────
          AuthHeaders(
            mainText: 'Create New Password',
            subText:
                'Create a secure new password to protect your account and keep your information safe always.',
          ),

          SizedBox(height: ScreenUtils.vXl),

          // ── New Password ───────────────────────────────────────────────────
          Obx(
            () => AuthTextField(
              label: 'Password*',
              hint: 'Create a password',
              controller: controller.passwordController,
              obscureText: !controller.isPasswordVisible.value,
              showToggle: true,
              onToggle: controller.togglePasswordVisibility,
              errorText: controller.passwordError.value,
            ),
          ),
          SizedBox(height: ScreenUtils.vXs),
          Text(
            'Must be at least 8 characters.',
            style: AppTextStyles.bodySM.copyWith(color: AppColors.bodyText),
          ),

          SizedBox(height: ScreenUtils.vMd),

          // ── Confirm Password ───────────────────────────────────────────────
          Obx(
            () => AuthTextField(
              label: 'Confirm Password',
              hint: 'Confirm your password',
              controller: controller.confirmPasswordController,
              obscureText: !controller.isConfirmPasswordVisible.value,
              showToggle: true,
              onToggle: controller.toggleConfirmPasswordVisibility,
              errorText: controller.confirmPasswordError.value,
            ),
          ),

          SizedBox(height: 450.h),

          // ── Set New Password Button ────────────────────────────────────────
          Obx(
            () => AppButton(
              text: 'Set New Password',
              onPressed: controller.setNewPassword,
              isLoading: controller.isLoading.value,
            ),
          ),
        ],
      ),
    );
  }
}
