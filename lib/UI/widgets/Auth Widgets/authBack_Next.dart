import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:framt/core/theme/appText_styles.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:framt/core/utils/screen_utils.dart';

class AuthBackNextRow extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onNext;
  final String nextLabel;
  final bool isLoading;

  const AuthBackNextRow({
    super.key,
    required this.onBack,
    required this.onNext,
    this.nextLabel = 'Next',
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: ScreenUtils.buttonHeight,
            child: OutlinedButton(
              onPressed: onBack,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.headingText,
                side: BorderSide(color: AppColors.secondarySurface),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(ScreenUtils.radiusSm),
                ),
              ),
              child: Text(
                'Back',
                style: AppTextStyles.buttonLG.copyWith(
                  color: AppColors.headingText,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: ScreenUtils.md),
        Expanded(
          child: SizedBox(
            height: ScreenUtils.buttonHeight,
            child: ElevatedButton(
              onPressed: isLoading ? null : onNext,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(ScreenUtils.radiusSm),
                ),
              ),
              child: isLoading
                  ? SizedBox(
                      width: 20.w,
                      height: 20.w,
                      child: CircularProgressIndicator(
                        color: AppColors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      nextLabel,
                      style: AppTextStyles.buttonLG.copyWith(
                        color: AppColors.white,
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
