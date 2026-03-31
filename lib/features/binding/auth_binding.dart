import 'package:framt/features/Controller/Auth%20Controllers/createPass_controller.dart';
import 'package:framt/features/Controller/Auth%20Controllers/forgetPass_controller.dart';
import 'package:framt/features/Controller/Auth%20Controllers/login_controller.dart';
import 'package:framt/features/Controller/Auth%20Controllers/otp_controller.dart';
import 'package:framt/features/Controller/Auth%20Controllers/signup_controller.dart';
import 'package:get/get.dart';

class SignUpBinding extends Bindings {
  @override
  void dependencies() =>
      Get.lazyPut<SignUpController>(() => SignUpController());
}

class LoginBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<LoginController>(() => LoginController());
}

class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() =>
      Get.lazyPut<ForgotPasswordController>(() => ForgotPasswordController());
}

class OtpVerificationBinding extends Bindings {
  @override
  void dependencies() =>
      Get.lazyPut<OtpVerificationController>(() => OtpVerificationController());
}

class CreateNewPasswordBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<CreateNewPasswordController>(
    () => CreateNewPasswordController(),
  );
}
