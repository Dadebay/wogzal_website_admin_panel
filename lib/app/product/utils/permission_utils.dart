import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Global yetki yardımcı sınıfı.
/// Tüm kullanıcılar (admin dahil) yalnızca DB'deki izinlere göre kontrol edilir.
class PermissionUtils {
  static final GetStorage _box = GetStorage();

  /// Reaktif izin listesi — Obx ile dinlenebilir.
  static final RxList<String> rxPermissions = RxList<String>.from(
    List<String>.from(GetStorage().read('permissions') ?? []),
  );

  /// İzin listesini güncelledikten sonra rxPermissions'ı da günceller.
  static void refreshPermissions() {
    rxPermissions.value = List<String>.from(_box.read('permissions') ?? []);
  }

  /// Kullanıcının Excel dışa aktarma yetkisi olup olmadığını döner.
  static bool canExportExcel() {
    final perms = List<String>.from(_box.read('permissions') ?? []);
    return perms.contains('export_excel');
  }

  /// Kullanıcının verilen permission_key için yetkisi olup olmadığını döner.
  static bool hasPermission(String permissionKey) {
    final perms = List<String>.from(_box.read('permissions') ?? []);
    return perms.contains(permissionKey);
  }

  /// Reaktif versiyon — Obx içinde kullanılır.
  static bool hasPermissionRx(String permissionKey) {
    return rxPermissions.contains(permissionKey);
  }
}
