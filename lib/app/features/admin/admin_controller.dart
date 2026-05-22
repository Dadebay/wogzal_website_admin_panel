import 'package:get/get.dart';

enum AdminPage {
  dashboard,
  tickets,
  schedules,
  stations,
  users,
  reports,
  payments,
  notifications,
  settings,
}

class AdminController extends GetxController {
  final Rx<AdminPage> currentPage = AdminPage.dashboard.obs;

  void navigateTo(AdminPage page) => currentPage.value = page;

  String get pageTitle {
    switch (currentPage.value) {
      case AdminPage.dashboard:
        return 'Dashboard';
      case AdminPage.tickets:
        return 'Biletler';
      case AdminPage.schedules:
        return 'Seferler';
      case AdminPage.stations:
        return 'İstasyonlar';
      case AdminPage.users:
        return 'Kullanıcılar';
      case AdminPage.reports:
        return 'Raporlar';
      case AdminPage.payments:
        return 'Ödemeler';
      case AdminPage.notifications:
        return 'Bildirimler';
      case AdminPage.settings:
        return 'Ayarlar';
    }
  }
}
