import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:framt/core/utils/app_strings.dart';
import 'package:framt/core/utils/screen_utils.dart';

class AuthSSOButtons extends StatelessWidget {
  final VoidCallback onGoogle;
  final VoidCallback onApple;

  const AuthSSOButtons({
    super.key,
    required this.onGoogle,
    required this.onApple,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _SSOButton(img: google, onTap: onGoogle),
        SizedBox(width: ScreenUtils.md),
        _SSOButton(img: apple, onTap: onApple),
      ],
    );
  }
}

class _SSOButton extends StatelessWidget {
  final String img;
  final VoidCallback onTap;

  const _SSOButton({required this.img, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: ScreenUtils.buttonHeight,
          decoration: BoxDecoration(
            color: AppColors.secondarySurface,
            borderRadius: BorderRadius.circular(ScreenUtils.radiusSm),
            border: Border.all(color: AppColors.borderGrey),
          ),
          child: Center(
            child: Image.asset(img, width: 24.w, height: 24.w),
          ),
        ),
      ),
    );
  }
}
