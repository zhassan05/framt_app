import 'package:flutter/material.dart';
import 'package:framt/core/theme/appText_styles.dart';
import 'package:framt/core/theme/app_colors.dart';

class ResendTimerText extends StatelessWidget {
  final int secondsLeft;
  final VoidCallback? onResend;

  const ResendTimerText({super.key, required this.secondsLeft, this.onResend});

  String get _formatted {
    final m = (secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: 'Resent code in: ',
        style: AppTextStyles.labelLG.copyWith(
          color: AppColors.bodyText,
          fontWeight: FontWeight.w400,
        ),
        children: [
          TextSpan(
            text: _formatted,
            style: AppTextStyles.labelLG.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
