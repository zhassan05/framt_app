import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/auth_headers.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/auth_textfield.dart';
import 'package:framt/UI/widgets/Auth%20Widgets/social_button.dart';
import 'package:framt/UI/widgets/Common/app_button.dart';
import 'package:framt/UI/widgets/Common/screens_scaffold.dart';
import 'package:framt/core/theme/appText_styles.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:framt/core/utils/screen_utils.dart';
import 'package:framt/features/Controller/Auth%20Controllers/signup_controller.dart';
import 'package:get/get.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Heading ────────────────────────────────────────────────────────
          AuthHeaders(
            mainText: 'Create Account',
            subText: 'Join FRAMT to start your journey.',
          ),

          SizedBox(height: ScreenUtils.vXl),

          // ── Full Name ──────────────────────────────────────────────────────
          Obx(
            () => AuthTextField(
              label: 'First Name*',
              hint: 'Enter your full name',
              controller: controller.fullNameController,
              errorText: controller.fullNameError.value,
            ),
          ),

          SizedBox(height: ScreenUtils.vMd),

          // ── Phone ──────────────────────────────────────────────────────────
          Obx(
            () => AuthTextField(
              label: 'Phone Number*',
              hint: 'Enter your phone number',
              controller: controller.phoneController,
              keyboardType: TextInputType.phone,
              errorText: controller.phoneError.value,
            ),
          ),

          SizedBox(height: ScreenUtils.vMd),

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

          SizedBox(height: ScreenUtils.vMd),

          // ── Password ───────────────────────────────────────────────────────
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
            'Must be at least 8 characters',
            style: AppTextStyles.bodySM.copyWith(color: AppColors.bodyText),
          ),

          SizedBox(height: ScreenUtils.vMd),

          // ── Confirm Password ───────────────────────────────────────────────
          Obx(
            () => AuthTextField(
              label: 'Confirm Password*',
              hint: 'Confirm your password',
              controller: controller.confirmPasswordController,
              obscureText: !controller.isConfirmPasswordVisible.value,
              showToggle: true,
              onToggle: controller.toggleConfirmPasswordVisibility,
              errorText: controller.confirmPasswordError.value,
            ),
          ),

          SizedBox(height: 100.h),

          // ── Create Account Button ──────────────────────────────────────────
          Obx(
            () => AppButton(
              text: 'Create account',
              onPressed: controller.createAccount,
              isLoading: controller.isLoading.value,
            ),
          ),

          SizedBox(height: ScreenUtils.vMd),

          // ── SSO Buttons ────────────────────────────────────────────────────
          AuthSSOButtons(
            onGoogle: controller.signInWithGoogle,
            onApple: controller.signInWithApple,
          ),

          SizedBox(height: ScreenUtils.vMd),

          // ── Log in link ────────────────────────────────────────────────────
          Center(
            child: GestureDetector(
              onTap: controller.goToLogin,
              child: RichText(
                text: TextSpan(
                  text: 'Already have an account? ',
                  style: AppTextStyles.bodyMD.copyWith(
                    color: AppColors.bodyText,
                  ),
                  children: [
                    TextSpan(
                      text: 'Log in',
                      style: AppTextStyles.labelMD.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
