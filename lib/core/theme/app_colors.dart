import 'package:flutter/material.dart';

class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  //---------------------------------------------------------------------------
  // BACKGROUND COLORS
  //---------------------------------------------------------------------------

  /// Main background color - Black
  static const Color background = Color(0xFF000000);

  /// Notification card background - Blue with 7% opacity
  static const Color notificationCardBg = Color(
    0x125366FF,
  ); // #5366FF with 7% opacity (0x12 = ~7%)

  //---------------------------------------------------------------------------
  // TEXT COLORS
  //---------------------------------------------------------------------------

  /// Heading text color - White
  static const Color headingText = Color(0xFFFFFFFF);

  /// Body text color - Medium Gray
  static const Color bodyText = Color(0xFF717680);

  /// Label text color - Light Gray
  static const Color labelText = Color(0xFFA4A7AE);

  static const Color borderGrey = Color(0xFF252B37);

  /// Primary text color (alias for headingText for backward compatibility)
  static const Color primaryText = headingText;

  /// Secondary text color (alias for bodyText for backward compatibility)
  static const Color secondaryText = bodyText;

  /// Tertiary text color (alias for labelText for backward compatibility)
  static const Color tertiaryText = labelText;

  /// Disabled/Hint text color
  static const Color disabledText = Color(0xFF717680);

  static const Color lightGreyText = Color(0xFFA4A7AE);

  //---------------------------------------------------------------------------
  // BUTTON & BRAND COLORS
  //---------------------------------------------------------------------------

  /// Primary brand color - Blue
  static const Color primary = Color(0xFF5366FF);

  /// Gradient blue - End color
  static const Color gradientBlueEnd = Color(0xFF5D6EFC);

  //---------------------------------------------------------------------------
  // STATUS COLORS
  //---------------------------------------------------------------------------

  /// Success/Green text - Bright Green
  static const Color success = Color(0xFF009F00);

  /// Success text/icon - Bright Green
  static const Color successText = Color(0xFF009F00);

  /// Done (design green) - Used for "Done" status
  static const Color done = Color(0xFF009F00);

  /// Error/Red text - Bright Red
  static const Color error = Color(0xFFD90000);

  /// Overdue (design red) - Used for "Overdue" status
  static const Color overdue = Color(0xFFD90000);

  /// Warning text/icon - Amber/Orange (keeping for compatibility)
  static const Color warning = Color(0xFFF59E0B);

  //---------------------------------------------------------------------------
  // SEMANTIC COLORS
  //---------------------------------------------------------------------------

  /// Border color - Blue (matching button border)
  static const Color border = Color(0xFF5366FF);

  /// Success surface - Light Green (keeping for compatibility)
  static const Color successSurface = Color(0xFF009F00);

  /// Disabled/Inactive surface
  static const Color disabledSurface = Color(0xFF1E1E1E);

  /// Secondary surface (for alternate backgrounds)
  static const Color secondarySurface = Color(0xFF0D0D0D);

  static const Color white = Color(0xFFFFFFFF);

  // Priority pill colors (keeping for compatibility)
  static const Color priorityHigh = Color(0xFFCA3500);
  static const Color priorityHighBg = Color(0xFFFFF7ED);
  static const Color priorityHighBorder = Color(0xFFFFD6A8);
  static const Color priorityMediumBg = Color(0xFFEFF6FF);
  static const Color priorityMediumBorder = Color(0xFFBEDBFF);

  // Maintenance detail screen-specific tag colors (keeping for compatibility)
  static const Color maintHigh = Color(0xFFD16C00);
  static const Color maintHighBg = Color(0x1AD16C00);
  static const Color maintOverdue = Color(0xFFD11100);
  static const Color maintOverdueBg = Color(0x1AD11100);

  //---------------------------------------------------------------------------
  // CONVENIENCE GETTERS WITH OPACITY
  //---------------------------------------------------------------------------

  /// Get primary color with custom opacity
  static Color primaryWithOpacity(double opacity) =>
      primary.withOpacity(opacity.clamp(0.0, 1.0));

  /// Get weekly color with custom opacity
  static Color weeklyWithOpacity(double opacity) =>
      primary.withValues(alpha: opacity.clamp(0.0, 1.0));

  /// Get "Upcoming" border color with custom opacity
  static Color upcomingWithOpacity(double opacity) =>
      disabledText.withValues(alpha: opacity.clamp(0.0, 1.0));

  /// Get error color with custom opacity
  static Color errorWithOpacity(double opacity) =>
      error.withOpacity(opacity.clamp(0.0, 1.0));

  /// Get overdue color with custom opacity
  static Color overdueWithOpacity(double opacity) =>
      overdue.withValues(alpha: opacity.clamp(0.0, 1.0));

  /// Get done color with custom opacity
  static Color doneWithOpacity(double opacity) =>
      done.withValues(alpha: opacity.clamp(0.0, 1.0));

  /// Get success color with custom opacity
  static Color successWithOpacity(double opacity) =>
      success.withOpacity(opacity.clamp(0.0, 1.0));

  /// Get warning color with custom opacity
  static Color warningWithOpacity(double opacity) =>
      warning.withOpacity(opacity.clamp(0.0, 1.0));

  /// Get gradient blue start with custom opacity
  static Color gradientBlueStartWithOpacity(double opacity) =>
      primary.withOpacity(opacity.clamp(0.0, 1.0));

  /// Get gradient blue end with custom opacity
  static Color gradientBlueEndWithOpacity(double opacity) =>
      gradientBlueEnd.withOpacity(opacity.clamp(0.0, 1.0));

  //---------------------------------------------------------------------------
  // MATERIAL THEME COLOR SCHEMES
  //---------------------------------------------------------------------------

  /// Light Theme Color Scheme (updated for new design)
  // static ColorScheme get lightScheme => const ColorScheme(
  //   brightness: Brightness.light,
  //   primary: primary,
  //   onPrimary: white,
  //   secondary: success,
  //   onSecondary: white,
  //   tertiary: warning,
  //   onTertiary: white,
  //   error: error,
  //   onError: white,
  //   surface: background,
  //   onSurface: headingText,
  //   surfaceContainerHighest: secondarySurface,
  //   onSurfaceVariant: bodyText,
  //   outline: primary,
  //   outlineVariant: border,
  //   scrim: error,
  //   shadow: Color(0x1AFFFFFF),
  //   inverseSurface: headingText,
  //   onInverseSurface: background,
  //   primaryContainer: primary,
  //   onPrimaryContainer: white,
  //   secondaryContainer: success,
  //   onSecondaryContainer: white,
  //   tertiaryContainer: warning,
  //   onTertiaryContainer: white,
  //   errorContainer: error,
  //   onErrorContainer: white,
  // );

  /// Dark Theme Color Scheme (updated for new design)
  static ColorScheme get darkScheme => const ColorScheme(
    brightness: Brightness.dark,
    primary: primary,
    onPrimary: white,
    secondary: success,
    onSecondary: white,
    tertiary: warning,
    onTertiary: white,
    error: error,
    onError: white,
    surface: background,
    onSurface: headingText,
    surfaceContainerHighest: secondarySurface,
    onSurfaceVariant: bodyText,
    outline: primary,
    outlineVariant: border,
    scrim: error,
    shadow: Color(0x1AFFFFFF),
    inverseSurface: headingText,
    onInverseSurface: background,
    primaryContainer: primary,
    onPrimaryContainer: white,
    secondaryContainer: success,
    onSecondaryContainer: white,
    tertiaryContainer: warning,
    onTertiaryContainer: white,
    errorContainer: error,
    onErrorContainer: white,
  );
}

extension AppColorExtensions on BuildContext {
  /// Get light theme color scheme
  //ColorScheme get lightScheme => AppColors.lightScheme;

  /// Get dark theme color scheme
  ColorScheme get darkScheme => AppColors.darkScheme;
}
