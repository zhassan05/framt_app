import 'package:flutter/material.dart';
import 'package:framt/core/theme/app_colors.dart';
import 'package:framt/core/utils/screen_utils.dart';

class ScreenScaffold extends StatelessWidget {
  final Widget child;
  final bool resizeToAvoidBottomInset;

  const ScreenScaffold({
    super.key,
    required this.child,
    this.resizeToAvoidBottomInset = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenUtils.authHorizontalMargin,
            vertical: ScreenUtils.authTopMargin,
          ),
          child: child,
        ),
      ),
    );
  }
}
