import 'package:flutter/material.dart';

/// A full-width parallax banner strip shown between sections.
/// Uses a dramatic railway landscape photo with a text overlay.
class BannerStrip extends StatefulWidget {
  const BannerStrip({super.key, required this.scrollController});
  final ScrollController scrollController;

  @override
  State<BannerStrip> createState() => _BannerStripState();
}

class _BannerStripState extends State<BannerStrip> {
  static const double _h = 420;
  static const double _extra = 100;

  double _parallax() {
    if (!widget.scrollController.hasClients) return 0;
    final offset = widget.scrollController.offset;
    return ((offset - 1100) * 0.22).clamp(-_extra, _extra);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.scrollController,
      builder: (ctx, _) {
        final p = _parallax();
        return SizedBox(
          height: _h,
          child: ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                // ── Parallax photo (sunset railway bridge) ───────────────
                Positioned(
                  top: -_extra + p,
                  left: 0,
                  right: 0,
                  child: SizedBox(
                    height: _h + _extra * 2,
                    child: Image.asset('assets/products/3.jpg', fit: BoxFit.cover),
                  ),
                ),

                // ── Dark warm overlay ────────────────────────────────────
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xCC000000),
                        Color(0x77000000),
                        Color(0x88000000),
                        Color(0xCC000000),
                      ],
                      stops: [0.0, 0.35, 0.65, 1.0],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),

                // ── Centered text content ─────────────────────────────────
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Small label chip
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.30),
                          ),
                        ),
                        child: const Text(
                          'T\u00dcRKMENISTAN DEMIR\u00ddOLLARY',
                          style: TextStyle(
                            fontFamily: 'Gilroy',
                            fontSize: 12,
                            letterSpacing: 3,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),

                      // Big headline
                      Text(
                        'G\u00dcN\u00d4R\u0130\u00d1 ON \u00dcST\u00dcNDE\u2026',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -1,
                          shadows: [
                            Shadow(
                              color: Colors.black.withOpacity(0.80),
                              blurRadius: 20,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Subtitle
                      Text(
                        'Demirýol ulgamy — geljekde durnukly aragatnaşyk.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 17,
                          color: Colors.white.withOpacity(0.88),
                          height: 1.6,
                          shadows: [
                            Shadow(
                              color: Colors.black.withOpacity(0.70),
                              blurRadius: 12,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Stats row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _Stat(number: '3 000+', label: 'km ýol'),
                          _VertDivider(),
                          _Stat(number: '10M+', label: 'ýolagçy / ýyl'),
                          _VertDivider(),
                          _Stat(number: '5', label: 'welaýata'),
                          _VertDivider(),
                          _Stat(number: '24/7', label: 'hyzmat'),
                        ],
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

class _Stat extends StatelessWidget {
  const _Stat({required this.number, required this.label});
  final String number;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: Color(0xffFFD700),
              shadows: [
                Shadow(
                  color: Color(0x99000000),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 13,
              color: Colors.white.withOpacity(0.75),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _VertDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40,
      color: Colors.white.withOpacity(0.25),
    );
  }
}
