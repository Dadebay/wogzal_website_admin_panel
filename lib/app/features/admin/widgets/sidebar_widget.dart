import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:sanly_sahypa/app/features/admin/admin_controller.dart';
import 'package:sanly_sahypa/app/features/auth/auth_controller.dart';

class SidebarWidget extends StatelessWidget {
  const SidebarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AdminController>();
    final auth = Get.find<AuthController>();

    return Container(
      width: 260,
      color: const Color(0xff0d1e5e),
      child: Column(
        children: [
          // Logo header
          Container(
            height: 80,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.white.withOpacity(0.10)),
              ),
            ),
            child: Row(
              children: [
                Image.asset(
                  'assets/image/sanlysahypa.png',
                  height: 40,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.train_rounded, color: Color(0xff1946bb), size: 26),
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Wogzal',
                      style: TextStyle(
                        fontFamily: 'Gilroy',
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      'Admin Panel',
                      style: TextStyle(
                        fontFamily: 'Gilroy',
                        fontSize: 11,
                        color: Colors.white60,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // User card
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.10),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.12)),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xffFFD700), Color(0xffFFA500)],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      auth.currentUserInitials,
                      style: const TextStyle(
                        color: Color(0xff0d1e5e),
                        fontWeight: FontWeight.w900,
                        fontFamily: 'Gilroy',
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        auth.currentUserName,
                        style: const TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Administrator',
                        style: TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 11,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Menu items
          Expanded(
            child: Obx(
              () => ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _SectionLabel('ESASY BÖLÜMLER'),
                  _SidebarItem(
                    icon: HugeIcons.strokeRoundedDashboardSquare02,
                    label: 'Dashboard',
                    page: AdminPage.dashboard,
                    current: ctrl.currentPage.value,
                    onTap: () => ctrl.navigateTo(AdminPage.dashboard),
                  ),
                  _SidebarItem(
                    icon: HugeIcons.strokeRoundedTicket01,
                    label: 'Biletler',
                    page: AdminPage.tickets,
                    current: ctrl.currentPage.value,
                    onTap: () => ctrl.navigateTo(AdminPage.tickets),
                  ),
                  _SidebarItem(
                    icon: HugeIcons.strokeRoundedTrain01,
                    label: 'Seferler',
                    page: AdminPage.schedules,
                    current: ctrl.currentPage.value,
                    onTap: () => ctrl.navigateTo(AdminPage.schedules),
                  ),
                  _SidebarItem(
                    icon: HugeIcons.strokeRoundedLocation01,
                    label: 'İstasyonlar',
                    page: AdminPage.stations,
                    current: ctrl.currentPage.value,
                    onTap: () => ctrl.navigateTo(AdminPage.stations),
                  ),
                  _SidebarItem(
                    icon: HugeIcons.strokeRoundedUserMultiple,
                    label: 'Kullanıcılar',
                    page: AdminPage.users,
                    current: ctrl.currentPage.value,
                    onTap: () => ctrl.navigateTo(AdminPage.users),
                  ),
                  _SectionLabel('YÖNETİM'),
                  _SidebarItem(
                    icon: HugeIcons.strokeRoundedFile02,
                    label: 'Raporlar',
                    page: AdminPage.reports,
                    current: ctrl.currentPage.value,
                    onTap: () => ctrl.navigateTo(AdminPage.reports),
                  ),
                  _SidebarItem(
                    icon: HugeIcons.strokeRoundedCreditCard,
                    label: 'Ödemeler',
                    page: AdminPage.payments,
                    current: ctrl.currentPage.value,
                    onTap: () => ctrl.navigateTo(AdminPage.payments),
                  ),
                  _SidebarItem(
                    icon: HugeIcons.strokeRoundedNotification02,
                    label: 'Bildirimler',
                    page: AdminPage.notifications,
                    current: ctrl.currentPage.value,
                    onTap: () => ctrl.navigateTo(AdminPage.notifications),
                  ),
                  _SidebarItem(
                    icon: HugeIcons.strokeRoundedSettings01,
                    label: 'Ayarlar',
                    page: AdminPage.settings,
                    current: ctrl.currentPage.value,
                    onTap: () => ctrl.navigateTo(AdminPage.settings),
                  ),
                ],
              ),
            ),
          ),

          // Logout button
          Container(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: () => auth.logout(),
              icon: const Icon(Icons.logout_rounded, size: 18, color: Colors.white),
              label: const Text(
                'Çykmak',
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.12),
                foregroundColor: Colors.white,
                elevation: 0,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: Colors.white.withOpacity(0.20)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Gilroy',
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: Colors.white.withOpacity(0.40),
          letterSpacing: 1.0,
        ),
      ),
    );
  }
}

class _SidebarItem extends StatefulWidget {
  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.page,
    required this.current,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final AdminPage page;
  final AdminPage current;
  final VoidCallback onTap;

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isActive = widget.page == widget.current;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.only(bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: isActive
                ? Colors.white.withOpacity(0.15)
                : _hovered
                    ? Colors.white.withOpacity(0.07)
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isActive ? Colors.white.withOpacity(0.25) : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              HugeIcon(
                icon: widget.icon,
                color: isActive ? Colors.white : Colors.white.withOpacity(0.65),
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.label,
                  style: TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 14,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    color: isActive ? Colors.white : Colors.white.withOpacity(0.75),
                  ),
                ),
              ),
              if (isActive)
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Color(0xffFFD700),
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
