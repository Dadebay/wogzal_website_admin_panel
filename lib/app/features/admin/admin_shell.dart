import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';
import 'package:sanly_sahypa/app/features/admin/admin_controller.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/dashboard_view.dart';
import 'package:sanly_sahypa/app/features/admin/notifications/notifications_view.dart';
import 'package:sanly_sahypa/app/features/admin/payments/payments_view.dart';
import 'package:sanly_sahypa/app/features/admin/reports/reports_view.dart';
import 'package:sanly_sahypa/app/features/admin/schedules/schedules_view.dart';
import 'package:sanly_sahypa/app/features/admin/settings/settings_view.dart';
import 'package:sanly_sahypa/app/features/admin/stations/stations_view.dart';
import 'package:sanly_sahypa/app/features/admin/tickets/tickets_view.dart';
import 'package:sanly_sahypa/app/features/admin/users/users_view.dart';
import 'package:sanly_sahypa/app/features/admin/widgets/sidebar_widget.dart';
import 'package:sanly_sahypa/app/features/auth/auth_controller.dart';
import 'package:sanly_sahypa/app/product/constants/color_constants.dart';
import 'package:intl/intl.dart';

class AdminShell extends StatelessWidget {
  const AdminShell({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AdminController());
    Get.put(AuthController());

    return Scaffold(
      backgroundColor: const Color(0xfff0f4ff),
      body: Row(
        children: [
          const SidebarWidget(),
          Expanded(
            child: Column(
              children: [
                _TopBar(ctrl: ctrl),
                Expanded(
                  child: Obx(() => _buildPage(ctrl.currentPage.value)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(AdminPage page) {
    switch (page) {
      case AdminPage.dashboard:
        return const DashboardView();
      case AdminPage.tickets:
        return const TicketsView();
      case AdminPage.schedules:
        return const SchedulesView();
      case AdminPage.stations:
        return const StationsView();
      case AdminPage.users:
        return const UsersView();
      case AdminPage.reports:
        return const ReportsView();
      case AdminPage.payments:
        return const PaymentsView();
      case AdminPage.notifications:
        return const NotificationsView();
      case AdminPage.settings:
        return const SettingsView();
    }
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.ctrl});
  final AdminController ctrl;

  static String _getMonthName(int month) {
    const months = ['Ýanwar', 'Fewral', 'Mart', 'Aprel', 'Maý', 'Iýun', 'Iýul', 'Awgust', 'Sentýabr', 'Oktýabr', 'Noýabr', 'Dekabr'];
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final now = DateTime.now();
    String dateStr;
    try {
      dateStr = DateFormat('d MMMM yyyy', 'tk').format(now);
    } catch (e) {
      dateStr = '${now.day} ${_getMonthName(now.month)} ${now.year}';
    }

    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 28),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xffe8ecf4))),
      ),
      child: Row(
        children: [
          // Date + breadcrumb
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bugün — $dateStr',
                style: const TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 13,
                  color: Color(0xff8892b0),
                ),
              ),
              Obx(() => Text(
                    ctrl.pageTitle,
                    style: const TextStyle(
                      fontFamily: 'Gilroy',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff0d1e5e),
                    ),
                  )),
            ],
          ),

          const Spacer(),

          // Live badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xffdcffce),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xff3ead2c),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'Canlı',
                  style: TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff3ead2c),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // Notification bell
          Stack(
            children: [
              IconButton(
                onPressed: () => ctrl.navigateTo(AdminPage.notifications),
                icon: const Icon(Icons.notifications_outlined, color: Color(0xff8892b0)),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 8),

          // Website shortcut
          TextButton.icon(
            onPressed: () => Get.toNamed(AppRoutes.website),
            icon: const Icon(Icons.open_in_new_rounded, size: 16, color: Color(0xff8892b0)),
            label: const Text(
              'Web sahypa',
              style: TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 13,
                color: Color(0xff8892b0),
              ),
            ),
          ),

          const SizedBox(width: 16),

          // User avatar
          CircleAvatar(
            radius: 18,
            backgroundColor: ColorConstants.kPrimaryColor,
            child: Text(
              auth.currentUserInitials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontFamily: 'Gilroy',
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
