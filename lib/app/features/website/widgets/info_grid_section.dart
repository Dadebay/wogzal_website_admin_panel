import 'package:flutter/material.dart';

class InfoGridSection extends StatelessWidget {
  const InfoGridSection({super.key});

  static const _items = [
    _GridItem(
      title: 'Elektron Bilet',
      subtitle: 'Onla\u00fdn satyn al, ha\u00e7an-da islese ulan',
      icon: Icons.qr_code_2_rounded,
      colorA: Color(0xff1946bb),
      colorB: Color(0xff187bff),
      image: 'assets/products/1.png',
    ),
    _GridItem(
      title: 'Gatnaw Tertibi',
      subtitle: '\u00c4hli ugurlar we wagtlar',
      icon: Icons.schedule_rounded,
      colorA: Color(0xff0d5ca8),
      colorB: Color(0xff2196F3),
      image: 'assets/products/4.png',
    ),
    _GridItem(
      title: 'Kassalar',
      subtitle: '\u00ddakyn bilet kassasyny tap',
      icon: Icons.storefront_rounded,
      colorA: Color(0xff1a2470),
      colorB: Color(0xff3949AB),
      image: 'assets/products/5.png',
    ),
    _GridItem(
      title: 'Mobile Go\u015fundylar',
      subtitle: 'iOS we Android \u00fc\u00e7in el\u00fdeterli',
      icon: Icons.phone_iphone_rounded,
      colorA: Color(0xff006838),
      colorB: Color(0xff00c464),
      image: 'assets/products/6.png',
    ),
    _GridItem(
      title: 'Lokasiya',
      subtitle: 'Stansi\u00fdalar\u00fd\u00f1 \u00fdorle\u015fi\u015f kartasy',
      icon: Icons.map_rounded,
      colorA: Color(0xff8B1A00),
      colorB: Color(0xffE65100),
      image: 'assets/products/2.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xfff0f4ff),
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 72),
      child: Column(
        children: [
          const Text(
            'S\u0130Z\u0130\u00d1 ELEKTRON B\u0130LED\u0130\u00d1\u0130Z!',
            style: TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Color(0xff0d1e5e),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            '"Demir\u00fdollary" a\u00e7yk g\u00f6rn\u00fc\u015fli pa\u00fddarlar jemgy\u00fdetini\u00f1 resmi sahypasyndan '
            'elektron biletleri onla\u00fdyn satyn almak m\u00fcmkin\u00e7iligi \u00fdola go\u00fduldy.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 16,
              color: const Color(0xff555f7e).withOpacity(0.9),
              height: 1.7,
            ),
          ),
          const SizedBox(height: 48),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: _items
                  .map((item) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 7),
                          child: _GridCard(item: item),
                        ),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _GridItem {
  const _GridItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.colorA,
    required this.colorB,
    required this.image,
  });
  final String title;
  final String subtitle;
  final IconData icon;
  final Color colorA;
  final Color colorB;
  final String image;
}

class _GridCard extends StatefulWidget {
  const _GridCard({required this.item});
  final _GridItem item;

  @override
  State<_GridCard> createState() => _GridCardState();
}

class _GridCardState extends State<_GridCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.identity()..translate(0.0, _hovered ? -10.0 : 0.0),
        height: 310,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: item.colorA.withOpacity(_hovered ? 0.45 : 0.15),
              blurRadius: _hovered ? 40 : 14,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // ── Full card image ──────────────────────────────────────
              AnimatedScale(
                scale: _hovered ? 1.08 : 1.0,
                duration: const Duration(milliseconds: 450),
                child: Image.asset(item.image, fit: BoxFit.cover),
              ),

              // ── Top subtle color wash ────────────────────────────────
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      item.colorA.withOpacity(0.50),
                      Colors.transparent,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.center,
                  ),
                ),
              ),

              // ── Bottom dark gradient for text readability ────────────
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      item.colorA.withOpacity(0.80),
                      item.colorA.withOpacity(0.97),
                    ],
                    stops: const [0.25, 0.68, 1.0],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              // ── Icon top-center ──────────────────────────────────────
              Positioned(
                top: 22,
                left: 0,
                right: 0,
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: _hovered ? 62 : 52,
                    height: _hovered ? 62 : 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.22),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.55),
                        width: 1.5,
                      ),
                    ),
                    child: Icon(
                      item.icon,
                      color: Colors.white,
                      size: _hovered ? 28 : 24,
                    ),
                  ),
                ),
              ),

              // ── Text + button at bottom ──────────────────────────────
              Positioned(
                left: 18,
                right: 18,
                bottom: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontFamily: 'Gilroy',
                        fontWeight: FontWeight.w800,
                        fontSize: 17,
                        color: Colors.white,
                        shadows: [
                          Shadow(color: Color(0xAA000000), blurRadius: 6),
                        ],
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item.subtitle,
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
                    const SizedBox(height: 14),

                    // "More" button
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: _hovered
                            ? Colors.white
                            : Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.white.withOpacity(
                              _hovered ? 0.0 : 0.40),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Gi\u00f1i\u015fle\u00fdin',
                            style: TextStyle(
                              fontFamily: 'Gilroy',
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: _hovered ? item.colorA : Colors.white,
                            ),
                          ),
                          const SizedBox(width: 5),
                          AnimatedSlide(
                            offset: _hovered
                                ? const Offset(0.25, 0)
                                : Offset.zero,
                            duration: const Duration(milliseconds: 200),
                            child: Icon(
                              Icons.arrow_forward_rounded,
                              size: 13,
                              color: _hovered ? item.colorA : Colors.white,
                            ),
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
      ),
    );
  }
}
