import 'package:flutter/material.dart';
import 'package:sanly_sahypa/app/features/website/widgets/search_section.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xff0d1e5e),
            Color(0xff1946bb),
            Color(0xff1a6fd4),
          ],
          stops: [0.0, 0.55, 1.0],
        ),
      ),
      child: Stack(
        children: [
          // ── Decorative background circles ───────────────────────────────
          Positioned(
            top: -80,
            right: -80,
            child: Container(
              width: 420,
              height: 420,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),
          Positioned(
            bottom: -60,
            right: 200,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.04),
              ),
            ),
          ),
          Positioned(
            top: 40,
            left: -40,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.03),
              ),
            ),
          ),

          // ── Dotted grid (subtle) ────────────────────────────────────────
          Positioned.fill(
            child: CustomPaint(painter: _DotGridPainter()),
          ),

          // ── Content ─────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(80, 64, 80, 72),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                        color: Colors.white.withOpacity(0.25), width: 1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xff4ADE80),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'T\u00fcrkmenistan demir\u00fdol gatnawlary',
                        style: TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Headline
                const Text(
                  'Sy\u00fdahat bizi\u00f1\nbilen ba\u015fla\u00f1\u00fdary!',
                  style: TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 56,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    height: 1.1,
                    letterSpacing: -1.5,
                  ),
                ),

                const SizedBox(height: 18),

                // Sub-headline
                Text(
                  'T\u00fcrkmenistany\u00f1 demir \u00fdol gatnawlary \u00fc\u00e7in\nonline bilet satyn aly\u00f1.',
                  style: TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 17,
                    color: Colors.white.withOpacity(0.72),
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 44),

                // ── Search card ───────────────────────────────────────────
                const SearchSection(),

                const SizedBox(height: 36),

                // ── Quick stats row ───────────────────────────────────────
                Row(
                  children: [
                    _QuickStat(
                      icon: Icons.train_rounded,
                      label: '6 ugur',
                      sub: 'her g\u00fcn',
                    ),
                    _StatDivider(),
                    _QuickStat(
                      icon: Icons.confirmation_number_rounded,
                      label: 'Onla\u00fdn bilet',
                      sub: '24/7 el\u00fdeterli',
                    ),
                    _StatDivider(),
                    _QuickStat(
                      icon: Icons.schedule_rounded,
                      label: 'Wagt jad\u00fbweli',
                      sub: 'Takyk maglumat',
                    ),
                    _StatDivider(),
                    _QuickStat(
                      icon: Icons.shield_rounded,
                      label: 'Howpsuz \u00f6d\u00e4w',
                      sub: 'SSL g\u00f6r\u00fcnmeli',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickStat extends StatelessWidget {
  const _QuickStat(
      {required this.icon, required this.label, required this.sub});
  final IconData icon;
  final String label;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            Text(
              sub,
              style: TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 11,
                color: Colors.white.withOpacity(0.60),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 32,
      margin: const EdgeInsets.symmetric(horizontal: 28),
      color: Colors.white.withOpacity(0.18),
    );
  }
}

// Subtle dot grid painter
class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.045)
      ..style = PaintingStyle.fill;
    const step = 32.0;
    for (double x = 0; x < size.width; x += step) {
      for (double y = 0; y < size.height; y += step) {
        canvas.drawCircle(Offset(x, y), 1.5, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
