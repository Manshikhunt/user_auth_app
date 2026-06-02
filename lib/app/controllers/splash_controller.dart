// lib/app/controllers/splash_controller.dart
import 'package:get/get.dart';
import '../services/storage_service.dart';

class SplashController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    navigateToNext();
  }

  void navigateToNext() async {
    await Future.delayed(Duration(seconds: 3));
    if (_storage.isLoggedIn()) {
      Get.offAllNamed('/home');
    } else {
      Get.offAllNamed('/login');
    }
  }
}
