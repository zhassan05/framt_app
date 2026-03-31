import 'package:framt/UI/Auth/forget_password.dart';
import 'package:framt/UI/Auth/login_screen.dart';
import 'package:framt/UI/Auth/newPass_screen.dart';
import 'package:framt/UI/Auth/otp_screen.dart';
import 'package:framt/UI/Auth/signup_screen.dart';
import 'package:framt/UI/Onboarding_Screens/onboarding_screen.dart';
import 'package:framt/UI/Onboarding_Screens/splash_screen.dart';
import 'package:framt/features/binding/auth_binding.dart';
import 'package:framt/features/binding/onboarding_binding.dart';
import 'package:framt/features/binding/splash_binding.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signup = '/signup';
  static const otpVerification = '/otp-verification';
  static const forgotPassword = '/forgot-password';
  static const createNewPassword = '/create-new-password';
}

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: AppRoutes.otpVerification,
      page: () => const OtpVerificationView(),
      binding: OtpVerificationBinding(),
    ),
    GetPage(
      name: AppRoutes.createNewPassword,
      page: () => const CreateNewPasswordView(),
      binding: CreateNewPasswordBinding(),
    ),
  ];
}
