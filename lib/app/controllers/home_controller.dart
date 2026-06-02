// lib/app/controllers/home_controller.dart
import 'package:get/get.dart';
import '../services/storage_service.dart';

class HomeController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();
  var userDetails = {}.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() {
    isLoading.value = true;
    final user = _storage.getCurrentUser();
    if (user != null) {
      userDetails.value = user;
    }
    isLoading.value = false;
  }

  void logout() {
    _storage.clearSession();
    Get.offAllNamed('/login');
  }
}
