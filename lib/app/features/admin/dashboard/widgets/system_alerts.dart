import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/dashboard_controller.dart';

class SystemAlertsWidget extends StatelessWidget {
  const SystemAlertsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<DashboardController>();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff1946bb).withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ulgam duýduryşlary',
            style: TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xff0d1e5e),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Obx(() => ListView.separated(
                  itemCount: ctrl.systemAlerts.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (ctx, i) => _AlertTile(alert: ctrl.systemAlerts[i]),
                )),
          ),
        ],
      ),
    );
  }
}

class _AlertTile extends StatelessWidget {
  const _AlertTile({required this.alert});
  final SystemAlert alert;

  Color get _bgColor {
    switch (alert.level) {
      case SystemAlertLevel.critical:
        return const Color(0xffffe0e0);
      case SystemAlertLevel.warning:
        return const Color(0xfffff8e0);
      case SystemAlertLevel.info:
        return const Color(0xffe0eeff);
      case SystemAlertLevel.success:
        return const Color(0xffdcffce);
    }
  }

  Color get _iconColor {
    switch (alert.level) {
      case SystemAlertLevel.critical:
        return Colors.red;
      case SystemAlertLevel.warning:
        return const Color(0xffffc107);
      case SystemAlertLevel.info:
        return const Color(0xff1946bb);
      case SystemAlertLevel.success:
        return const Color(0xff3ead2c);
    }
  }

  IconData get _icon {
    switch (alert.level) {
      case SystemAlertLevel.critical:
        return Icons.cancel_rounded;
      case SystemAlertLevel.warning:
        return Icons.warning_amber_rounded;
      case SystemAlertLevel.info:
        return Icons.info_outline_rounded;
      case SystemAlertLevel.success:
        return Icons.check_circle_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(_icon, color: _iconColor, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              alert.message,
              style: const TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 12,
                color: Color(0xff0d1e5e),
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            alert.time,
            style: TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 11,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}
