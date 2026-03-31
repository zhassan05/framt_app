import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:framt/core/theme/appText_styles.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:framt/core/utils/screen_utils.dart';

class AuthTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool obscureText;
  final bool showToggle;
  final VoidCallback? onToggle;
  final TextInputType keyboardType;
  final String? errorText;

  const AuthTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.obscureText = false,
    this.showToggle = false,
    this.onToggle,
    this.keyboardType = TextInputType.text,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label.replaceAll('*', ''),
            style: AppTextStyles.labelMD.copyWith(color: AppColors.labelText),
            children: label.contains('*')
                ? [
                    TextSpan(
                      text: '*',
                      style: AppTextStyles.labelSM.copyWith(
                        color: AppColors.error,
                      ),
                    ),
                  ]
                : [],
          ),
        ),
        SizedBox(height: ScreenUtils.vXs),
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: AppTextStyles.bodyMD.copyWith(color: AppColors.headingText),
          cursorColor: AppColors.primary,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.bodyMD.copyWith(
              color: AppColors.disabledText,
            ),
            errorText: errorText,
            suffixIcon: showToggle
                ? GestureDetector(
                    onTap: onToggle,
                    child: Icon(
                      obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.labelText,
                      size: ScreenUtils.iconMd,
                    ),
                  )
                : null,
            filled: true,
            fillColor: AppColors.secondarySurface,
            contentPadding: EdgeInsets.symmetric(
              horizontal: ScreenUtils.md,
              vertical: ScreenUtils.sm + 2.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.radiusSm),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.radiusSm),
              borderSide: BorderSide(color: AppColors.primary, width: 1),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ScreenUtils.radiusSm),
              borderSide: BorderSide(color: AppColors.error, width: 1),
            ),
          ),
        ),
      ],
    );
  }
}
