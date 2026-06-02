// lib/app/routes/app_pages.dart
import 'package:get/get.dart';
import 'package:task_assignment/app/controllers/auth_controller.dart';
import 'package:task_assignment/app/controllers/home_controller.dart';
import 'package:task_assignment/app/controllers/splash_controller.dart';
import '../modules/splash/splash_screen.dart';
import '../modules/login/login_screen.dart';
import '../modules/signup/signup_screen.dart';
import '../modules/home/home_screen.dart';

class AppPages {
  static const INITIAL = '/splash';

  static final routes = [
    GetPage(
      name: '/splash',
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(name: '/login', page: () => LoginScreen(), binding: AuthBinding()),
    GetPage(
      name: '/signup',
      page: () => SignupScreen(),
      binding: AuthBinding(),
    ),
    GetPage(name: '/home', page: () => HomeScreen(), binding: HomeBinding()),
  ];
}

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashController());
  }
}

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthController());
  }
}

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
  }
}
