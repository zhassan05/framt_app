import 'package:get/get.dart';
import 'package:framt/core/Routes/app_routes.dart';

class SplashController extends GetxController {
  bool _isNavigated = false;

  @override
  void onReady() {
    super.onReady();
    _navigateNext();
  }

  void _navigateNext() async {
    if (_isNavigated) return;
    _isNavigated = true;

    await Future.delayed(const Duration(seconds: 2));

    Get.offAllNamed(AppRoutes.onboarding);
  }
}
