import 'package:flutter/material.dart';
import 'package:framt/core/theme/appText_styles.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:framt/core/utils/screen_utils.dart';

class AuthHeaders extends StatelessWidget {
  final String mainText;
  final String subText;
  const AuthHeaders({super.key, required this.mainText, required this.subText});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          mainText,
          style: AppTextStyles.headingLG.copyWith(color: AppColors.headingText),
        ),
        SizedBox(height: ScreenUtils.vXs),
        Text(
          subText,
          style: AppTextStyles.bodyLG.copyWith(color: AppColors.bodyText),
        ),
      ],
    );
  }
}
