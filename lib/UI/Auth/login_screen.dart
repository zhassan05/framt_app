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
import 'package:framt/features/Controller/Auth%20Controllers/login_controller.dart';
import 'package:get/get.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Heading ────────────────────────────────────────────────────────
          AuthHeaders(
            mainText: 'Welcome Back',
            subText: 'Please enter your details to sign in.',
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

          SizedBox(height: ScreenUtils.vLg),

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

          SizedBox(height: ScreenUtils.vLg),

          // ── Remember me + Forgot password ──────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(
                () => Row(
                  children: [
                    SizedBox(
                      width: 20.w,
                      height: 20.w,
                      child: Checkbox(
                        value: controller.rememberMe.value,
                        onChanged: controller.toggleRememberMe,
                        activeColor: AppColors.primary,
                        checkColor: AppColors.labelText,
                        side: BorderSide(color: AppColors.borderGrey),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'Remember for 30 days',
                      style: AppTextStyles.bodyLG.copyWith(
                        color: AppColors.bodyText,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: controller.goToForgotPassword,
                child: Text(
                  'Forgot password',
                  style: AppTextStyles.labelMD.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 350.h),

          // ── Sign In Button ─────────────────────────────────────────────────
          Obx(
            () => AppButton(
              text: 'Sign in',
              onPressed: controller.signIn,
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

          // ── Sign Up link ───────────────────────────────────────────────────
          Center(
            child: GestureDetector(
              onTap: controller.goToSignUp,
              child: RichText(
                text: TextSpan(
                  text: "Don't have an account? ",
                  style: AppTextStyles.bodyMD.copyWith(
                    color: AppColors.bodyText,
                  ),
                  children: [
                    TextSpan(
                      text: 'Sign up',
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
