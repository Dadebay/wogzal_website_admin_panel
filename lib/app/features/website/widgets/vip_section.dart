import 'dart:ui';
import 'package:flutter/material.dart';

class VipSection extends StatefulWidget {
  const VipSection({super.key, required this.scrollController});
  final ScrollController scrollController;

  @override
  State<VipSection> createState() => _VipSectionState();
}

class _VipSectionState extends State<VipSection> {
  static const double _sectionH = 640;
  static const double _bgExtra = 160;

  double _parallax() {
    if (!widget.scrollController.hasClients) return 0;
    final s = widget.scrollController.offset;
    return ((s - 300) * 0.30).clamp(-_bgExtra, _bgExtra);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.scrollController,
      builder: (ctx, _) {
        final p = _parallax();
        return SizedBox(
          height: _sectionH,
          child: ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                // ── Parallax photo ──────────────────────────────────────────
                Positioned(
                  top: -_bgExtra + p,
                  left: 0,
                  right: 0,
                  child: SizedBox(
                    height: _sectionH + _bgExtra * 2,
                    child: Image.asset('assets/products/3.jpg', fit: BoxFit.cover),
                  ),
                ),

                // ── Layer 1: uniform dark base ─────────────────────────────
                Container(color: const Color(0xBB000D1C)),

                // ── Layer 2: directional gradient (extra dark on left) ─────
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xF2010A1A),
                        Color(0xCC020D20),
                        Color(0x55020D20),
                        Color(0x08020D20),
                      ],
                      stops: [0.0, 0.30, 0.60, 1.0],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),

                // ── Layer 3: vignette (top + bottom darken) ────────────────
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0x88000000),
                        Color(0x00000000),
                        Color(0x00000000),
                        Color(0xAA000000),
                      ],
                      stops: [0.0, 0.25, 0.75, 1.0],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),

                // ── Content ────────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 56),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // LEFT TEXT PANEL
                      Expanded(
                        flex: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Gold badge
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xffFFD700), Color(0xffD48A00)],
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'VIP  CLASS',
                                style: TextStyle(
                                  fontFamily: 'Gilroy',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xff1a1200),
                                  letterSpacing: 3,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Headline with text shadow
                            Text(
                              'T\u00c4ZE VIP\nWAGONLAR',
                              style: TextStyle(
                                fontFamily: 'Gilroy',
                                fontSize: 58,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                height: 1.05,
                                letterSpacing: -1.5,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.80),
                                    blurRadius: 24,
                                    offset: const Offset(0, 4),
                                  ),
                                  Shadow(
                                    color: Colors.black.withOpacity(0.60),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Gold accent line
                            Container(
                              width: 56,
                              height: 4,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xffFFD700), Color(0xffFF9500)],
                                ),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Description with shadow
                            Text(
                              'Ra\u00fdatlarymyza h\u00f6d\u00fcrle\u00fd\u00e4n hyzmatlarymyz\u00fd\u00f1\nhas hem hilini gowylandyrmak maksady bilen,\nt\u00e4ze VIP K\u00fcpe g\u00f6rn\u00fc\u015fli wagonlar \u00fdola go\u00fduldy.',
                              style: TextStyle(
                                fontFamily: 'Gilroy',
                                fontSize: 15.5,
                                color: Colors.white.withOpacity(0.92),
                                height: 1.80,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.70),
                                    blurRadius: 12,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 32),

                            // CTA buttons
                            Row(
                              children: [
                                _GoldBtn(
                                  label: 'Gi\u00f1i\u015fle\u00fdin bil',
                                  icon: Icons.arrow_forward_rounded,
                                  onTap: () {},
                                ),
                                const SizedBox(width: 20),
                                _PlayBtn(),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 56),

                      // RIGHT: frosted glass feature cards
                      Expanded(
                        flex: 4,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.restaurant_menu_rounded,
                                    label: 'A\u011f\u015famlyk nahary',
                                    sub: '\u00ddolag\u00e7ylykda hyzmat',
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.hotel_rounded,
                                    label: '\u00ddokary hilli d\u00fc\u015fek',
                                    sub: 'Ak \u00fdapynja we \u00fda\u015f\u00fdyk',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              children: [
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.local_cafe_rounded,
                                    label: '\u00c7a\u00fd we kofe',
                                    sub: 'Islegi\u00f1ize g\u00f6r\u00e4',
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.wifi_rounded,
                                    label: 'Media Wi-Fi',
                                    sub: 'G\u00fc\u00fdmenje \u00fc\u00e7in',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── Gold CTA Button ─────────────────────────────────────────────────────────
class _GoldBtn extends StatefulWidget {
  const _GoldBtn({required this.label, required this.icon, required this.onTap});
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  State<_GoldBtn> createState() => _GoldBtnState();
}

class _GoldBtnState extends State<_GoldBtn> {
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
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _h
                  ? [const Color(0xffFFC200), const Color(0xffE07000)]
                  : [const Color(0xffFFD700), const Color(0xffE8A000)],
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: const Color(0xffFFD700).withOpacity(_h ? 0.70 : 0.35),
                blurRadius: _h ? 28 : 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: const TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xff1a1200),
                ),
              ),
              const SizedBox(width: 8),
              Icon(widget.icon, size: 17, color: const Color(0xff1a1200)),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Video Play Button ────────────────────────────────────────────────────────
class _PlayBtn extends StatefulWidget {
  @override
  State<_PlayBtn> createState() => _PlayBtnState();
}

class _PlayBtnState extends State<_PlayBtn> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {},
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: _h
                    ? Colors.white.withOpacity(0.28)
                    : Colors.white.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(_h ? 0.70 : 0.45),
                  width: 1.5,
                ),
                boxShadow: _h
                    ? [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.20),
                          blurRadius: 16,
                        )
                      ]
                    : [],
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Wideo tany\u015fdyry\u015f',
                  style: TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.95),
                    fontWeight: FontWeight.w600,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.60),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
                Text(
                  '5 min 30 sek',
                  style: TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.65),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ── Frosted Glass Feature Card ───────────────────────────────────────────────
class _FeatureCard extends StatefulWidget {
  const _FeatureCard({required this.icon, required this.label, required this.sub});
  final IconData icon;
  final String label;
  final String sub;

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: _h
                  ? Colors.white.withOpacity(0.22)
                  : Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _h
                    ? Colors.white.withOpacity(0.55)
                    : Colors.white.withOpacity(0.22),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xffFFD700), Color(0xffFF9500)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xffFFD700).withOpacity(0.40),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(widget.icon, color: Colors.white, size: 22),
                ),
                const SizedBox(height: 14),
                Text(
                  widget.label,
                  style: const TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Color(0x99000000),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.sub,
                  style: TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.80),
                    height: 1.4,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.50),
                        blurRadius: 4,
                      ),
                    ],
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
