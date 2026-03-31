import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:framt/core/theme/appText_styles.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:framt/core/utils/screen_utils.dart';

class OtpInputRow extends StatelessWidget {
  static const int length = 6; // Always 6 digits
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;

  const OtpInputRow({
    super.key,
    required this.controllers,
    required this.focusNodes,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (i) {
        return Container(
          width: 53.33.w,
          height: 80.h,
          margin: EdgeInsets.symmetric(horizontal: 6.w),
          child: TextField(
            controller: controllers[i],
            focusNode: focusNodes[i],
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            style: AppTextStyles.headingLG.copyWith(
              color: AppColors.headingText,
            ),
            cursorColor: AppColors.primary,
            decoration: InputDecoration(
              counterText: '',
              filled: true,
              fillColor: AppColors.secondarySurface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(ScreenUtils.radiusSm),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(ScreenUtils.radiusSm),
                borderSide: BorderSide(color: AppColors.primary, width: 1.5),
              ),
            ),
            onChanged: (val) {
              if (val.isNotEmpty && i < length - 1) {
                FocusScope.of(context).requestFocus(focusNodes[i + 1]);
              } else if (val.isEmpty && i > 0) {
                FocusScope.of(context).requestFocus(focusNodes[i - 1]);
              }
            },
          ),
        );
      }),
    );
  }
}
