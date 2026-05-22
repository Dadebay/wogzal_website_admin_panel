import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';
import 'package:sanly_sahypa/app/features/website/widgets/ai_support_drawer.dart';

class WebsiteNavbar extends StatefulWidget {
  const WebsiteNavbar({super.key});

  @override
  State<WebsiteNavbar> createState() => _WebsiteNavbarState();
}

class _WebsiteNavbarState extends State<WebsiteNavbar> {
  // (code, flag asset path, full name)
  static const _langs = [
    ('TM', 'assets/image/tm.png', 'T\u00fcrkmen\u00e7e'),
    ('RU', 'assets/image/ru.png', '\u0420\u0443\u0441\u0441\u043a\u0438\u0439'),
    ('EN', 'assets/image/en.png', 'English'),
  ];

  int _selIdx = 0;

  static const _navItems = [
    ('Gatnaw Tertibi', AppRoutes.schedule),
    ('\u00ddolag\u00e7y Gatnawy', AppRoutes.passengerTravel),
    ('Logistika', AppRoutes.logistics),
    ('Hyzmatlar', AppRoutes.services),
    ('Habarlar', AppRoutes.news),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff1155E8), Color(0xff0A3DB5)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x441946bb),
            blurRadius: 24,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        children: [
          // ── Logo (double-tap → admin) ────────────────────────────────────
          GestureDetector(
            onDoubleTap: () => Get.toNamed(AppRoutes.login),
            child: Image.asset(
              'assets/image/sanlysahypa.png',
              height: 42,
              filterQuality: FilterQuality.high,
            ),
          ),

          // ── Nav links CENTERED ─────────────────────────────────────────────
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _navItems.map((item) => _NavLink(title: item.$1, route: item.$2)).toList(),
            ),
          ),

          const _AiAssistantBtn(),
          const SizedBox(width: 12),

          // ── Language dropdown ──────────────────────────────────────────────
          _LangDropdown(
            langs: _langs,
            selectedIdx: _selIdx,
            onSelect: (i) => setState(() => _selIdx = i),
          ),
        ],
      ),
    );
  }
}

class _AiAssistantBtn extends StatefulWidget {
  const _AiAssistantBtn();

  @override
  State<_AiAssistantBtn> createState() => _AiAssistantBtnState();
}

class _AiAssistantBtnState extends State<_AiAssistantBtn> {
  bool _hovered = false;

  Future<void> _openSupportChatDrawer() async {
    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'AI Support',
      barrierColor: const Color(0x66000000),
      transitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        final screenWidth = MediaQuery.of(dialogContext).size.width;
        final panelWidth = screenWidth < 560 ? screenWidth : 430.0;

        return Align(
          alignment: Alignment.centerRight,
          child: Material(
            color: Colors.transparent,
            elevation: 0,
            child: SizedBox(
              width: panelWidth,
              height: double.infinity,
              child: const AiSupportDrawer(),
            ),
          ),
        );
      },
      transitionBuilder: (dialogContext, animation, secondaryAnimation, child) {
        final slideAnimation = Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));

        return SlideTransition(
          position: slideAnimation,
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _openSupportChatDrawer,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: _hovered ? Colors.white : Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.white.withOpacity(_hovered ? 0.15 : 0.35),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                size: 16,
                color: _hovered ? const Color(0xff1155E8) : Colors.white,
              ),
              const SizedBox(width: 6),
              Text(
                'AI',
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: _hovered ? const Color(0xff1155E8) : Colors.white,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Language Dropdown
// ─────────────────────────────────────────────────────────────────────────────
class _LangDropdown extends StatefulWidget {
  const _LangDropdown({
    required this.langs,
    required this.selectedIdx,
    required this.onSelect,
  });
  final List<(String, String, String)> langs;
  final int selectedIdx;
  final ValueChanged<int> onSelect;

  @override
  State<_LangDropdown> createState() => _LangDropdownState();
}

class _LangDropdownState extends State<_LangDropdown> with SingleTickerProviderStateMixin {
  final _layerLink = LayerLink();
  OverlayEntry? _entry;
  bool _open = false;
  late AnimationController _anim;
  late Animation<double> _scale;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
    _scale = CurvedAnimation(parent: _anim, curve: Curves.easeOutBack);
    _fade = CurvedAnimation(parent: _anim, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _close();
    _anim.dispose();
    super.dispose();
  }

  void _toggle() => _open ? _close() : _openMenu();

  void _openMenu() {
    _open = true;
    _entry = OverlayEntry(builder: (_) => _buildOverlay());
    Overlay.of(context).insert(_entry!);
    _anim.forward(from: 0);
    setState(() {});
  }

  void _close() {
    if (_entry == null) return;
    _anim.reverse().then((_) {
      _entry?.remove();
      _entry = null;
      if (mounted) setState(() => _open = false);
    });
  }

  Widget _buildOverlay() {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _close,
      child: SizedBox.expand(
        child: Stack(
          children: [
            CompositedTransformFollower(
              link: _layerLink,
              targetAnchor: Alignment.bottomRight,
              followerAnchor: Alignment.topRight,
              offset: const Offset(0, 10),
              child: FadeTransition(
                opacity: _fade,
                child: ScaleTransition(
                  scale: _scale,
                  alignment: Alignment.topRight,
                  child: Material(
                    color: Colors.transparent,
                    child: Container(
                      width: 240,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.16),
                            blurRadius: 40,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
                            child: Text(
                              'SELECT LANGUAGE',
                              style: TextStyle(
                                fontFamily: 'Gilroy',
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.5,
                                color: Colors.grey.shade400,
                              ),
                            ),
                          ),
                          const Divider(height: 1, thickness: 1, color: Color(0xfff0f0f0)),
                          ...widget.langs.asMap().entries.map((e) {
                            final idx = e.key;
                            final (code, flagAsset, name) = e.value;
                            final isSelected = idx == widget.selectedIdx;
                            return _LangItem(
                              flagAsset: flagAsset,
                              name: name,
                              code: code,
                              selected: isSelected,
                              onTap: () {
                                widget.onSelect(idx);
                                _close();
                              },
                            );
                          }),
                          const SizedBox(height: 6),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final (code, flagAsset, name) = widget.langs[widget.selectedIdx];
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: _toggle,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: _open ? Colors.white.withOpacity(0.25) : Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.white.withOpacity(_open ? 0.60 : 0.35),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: Image.asset(
                    flagAsset,
                    width: 22,
                    height: 15,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  name,
                  style: const TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 6),
                AnimatedRotation(
                  turns: _open ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LangItem extends StatefulWidget {
  const _LangItem({
    required this.flagAsset,
    required this.name,
    required this.code,
    required this.selected,
    required this.onTap,
  });
  final String flagAsset;
  final String name;
  final String code;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_LangItem> createState() => _LangItemState();
}

class _LangItemState extends State<_LangItem> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          color: widget.selected
              ? const Color(0xffEEF3FF)
              : _h
                  ? const Color(0xffF5F8FF)
                  : Colors.transparent,
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.asset(
                  widget.flagAsset,
                  width: 28,
                  height: 19,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.name,
                  style: TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 14,
                    fontWeight: widget.selected ? FontWeight.w700 : FontWeight.w500,
                    color: widget.selected ? const Color(0xff1946bb) : const Color(0xff333d5c),
                  ),
                ),
              ),
              Text(
                widget.code,
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: widget.selected ? const Color(0xff1946bb) : const Color(0xffbbc2d8),
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Admin icon button
// ─────────────────────────────────────────────────────────────────────────────
class _AdminBtn extends StatefulWidget {
  @override
  State<_AdminBtn> createState() => _AdminBtnState();
}

class _AdminBtnState extends State<_AdminBtn> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => Get.toNamed(AppRoutes.login),
        child: Tooltip(
          message: 'Admin panel',
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _h ? Colors.white : Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(_h ? 0.0 : 0.45),
              ),
            ),
            child: Icon(
              Icons.lock_outline_rounded,
              color: _h ? const Color(0xff1155E8) : Colors.white,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Nav link
// ─────────────────────────────────────────────────────────────────────────────
class _NavLink extends StatefulWidget {
  const _NavLink({required this.title, required this.route});
  final String title;
  final String route;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => Get.toNamed(widget.route),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.title.toUpperCase(),
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _hovered ? Colors.white : Colors.white.withOpacity(0.80),
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 2),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: _hovered ? 28 : 0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
