// lib/app/services/storage_service.dart
import 'package:get_storage/get_storage.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:math';

class StorageService {
  final GetStorage _storage = GetStorage();
  late String _appDir;

  Future<StorageService> init() async {
    final directory = await getApplicationDocumentsDirectory();
    _appDir = directory.path;
    await Directory('$_appDir/user_images').create(recursive: true);
    return this;
  }

  // User management
  Future<void> saveUser(Map<String, dynamic> user) async {
    List<dynamic> users = _storage.read('users') ?? [];
    users.add(user);
    await _storage.write('users', users);
  }

  List<Map<String, dynamic>> getUsers() {
    List<dynamic> users = _storage.read('users') ?? [];
    return users.cast<Map<String, dynamic>>();
  }

  Map<String, dynamic>? getUserByEmail(String email) {
    final users = getUsers();
    try {
      return users.firstWhere((user) => user['email'] == email);
    } catch (e) {
      return null;
    }
  }

  bool emailExists(String email) {
    return getUserByEmail(email) != null;
  }

  Future<String> saveImage(XFile imageFile) async {
    final fileName =
        '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(10000)}.jpg';
    final savedPath = '$_appDir/user_images/$fileName';
    await File(imageFile.path).copy(savedPath);
    return savedPath;
  }

  // Session management
  void setSession(String email) {
    _storage.write('session_email', email);
  }

  String? getSession() {
    return _storage.read('session_email');
  }

  void clearSession() {
    _storage.remove('session_email');
  }

  bool isLoggedIn() {
    return getSession() != null;
  }

  Map<String, dynamic>? getCurrentUser() {
    final sessionEmail = getSession();
    if (sessionEmail == null) return null;
    return getUserByEmail(sessionEmail);
  }
}
