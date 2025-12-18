import 'dart:async';

import 'package:get/get.dart';
import 'package:online_course/pages/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashController extends GetxController {
  SplashController get getXID => Get.find<SplashController>();

  RxBool animate = false.obs;
  late Timer timer1, timer2;

  String? userId;

  @override
  void onInit() async {
    super.onInit();
    userId = '1';
  }

  Future startAnimation() async {
    if (!animate.value) {
      await Future.delayed(const Duration(milliseconds: 500));
      animate.value = true;
      await Future.delayed(const Duration(milliseconds: 7000));

      SharedPreferences prefs = await SharedPreferences.getInstance();
      var isUserLogin = prefs.getBool('isUserLogin') ?? false;
      var isFirstTime = prefs.getBool('isFirstTime') ?? true;
      var isGuestLogin = prefs.getBool('isGuestLogin') ?? false;

      if (isFirstTime) {
        // return Get.offAll(() => const OnboardingPage());
        return Get.offAll(() => const HomePage());
      }

      if (isUserLogin) {
        // return Get.offAll(() => const MainHomePage());
        return Get.offAll(() => const HomePage());
      } else {
        if (isGuestLogin) {
          // return Get.offAll(() => const MainHomePage());
          return Get.offAll(() => const HomePage());
        } else {
          // return Get.to(() => const WelcomePage());
          return Get.to(() => const HomePage());
        }
      }
    }
  }
}
