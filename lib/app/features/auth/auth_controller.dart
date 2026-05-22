import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';

class AuthController extends GetxController {
  final _box = GetStorage();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  static const _demoEmail = 'admin@wogzal.tm';
  static const _demoPassword = 'admin123';

  String get currentUserName => _box.read<String>('userName') ?? 'Admin';
  String get currentUserInitials {
    final name = currentUserName;
    final parts = name.split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : 'A';
  }

  bool get isLoggedIn {
    final token = _box.read<String>('token');
    return token != null && token.isNotEmpty;
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    errorMessage.value = '';
    await Future.delayed(const Duration(milliseconds: 800));

    if (email.trim() == _demoEmail && password == _demoPassword) {
      _box.write('token', 'demo_jwt_token_wogzal_2026');
      _box.write('userName', 'Admin Manager');
      Get.offAllNamed(AppRoutes.admin);
    } else {
      errorMessage.value = 'E-poçta ýa-da açar sözi nädogry.';
    }
    isLoading.value = false;
  }

  void logout() {
    _box.remove('token');
    _box.remove('userName');
    Get.offAllNamed(AppRoutes.login);
  }
}
