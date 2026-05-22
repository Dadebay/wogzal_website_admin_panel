import 'package:flutter/material.dart';

// Logo renkleri: #1565F5 parlak mavi, #4E9BF5 açık mavi, #A8CEFD sky blue
const _kFooterTop = Color(0xff1155E8);
const _kFooterBottom = Color(0xff0A3DB5);
const _kAccent = Color(0xff74B8FF);
const _kDivider = Color(0x33FFFFFF);

class WebsiteFooter extends StatelessWidget {
  const WebsiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_kFooterTop, _kFooterBottom],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          // accent top bar
          Container(
            height: 4,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xff74B8FF), Color(0xff1565F5), Color(0xff74B8FF)],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(80, 56, 80, 0),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── brand column ─────────────────────────────────
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.asset(
                                  'assets/image/sanlysahypa.png',
                                  width: 46,
                                  height: 46,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'WOGZAL',
                                style: TextStyle(
                                  fontFamily: 'Gilroy',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: 2.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Türkmenistanyň Demir Ýol Ulaglary',
                              style: TextStyle(
                                fontFamily: 'Gilroy',
                                fontSize: 12,
                                color: Color(0xffA8CEFD),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 22),
                          _InfoRow(
                            icon: Icons.location_on_outlined,
                            text: '744000, Türkmenistan, Aşgabat ş.,\nTürkmenbaşy şaýoly, jaý 7',
                          ),
                          const SizedBox(height: 12),
                          _InfoRow(
                            icon: Icons.phone_outlined,
                            text: '+993 (12) 383275',
                            bold: true,
                          ),
                          const SizedBox(height: 12),
                          _InfoRow(
                            icon: Icons.email_outlined,
                            text: 'info@demirýol.gov.tm',
                          ),
                          const SizedBox(height: 24),
                          Row(
                            children: [
                              _SocialBtn(icon: Icons.telegram, tooltip: 'Telegram'),
                              const SizedBox(width: 8),
                              _SocialBtn(icon: Icons.facebook_rounded, tooltip: 'Facebook'),
                              const SizedBox(width: 8),
                              _SocialBtn(icon: Icons.play_circle_outline_rounded, tooltip: 'YouTube'),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 40),

                    Expanded(
                      child: _FooterLinks(
                        title: 'Ýolagçy',
                        links: ['Ýolagçy gatnawlary', 'Elektron biletler', 'Gatnaw tertibi', 'Biz barada'],
                      ),
                    ),

                    Expanded(
                      child: _FooterLinks(
                        title: 'Habarlar',
                        links: ['Habarlar', 'Ýük gatnawlary', 'Habarlaşmak', 'Köp soralýan soraglar'],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _SectionTitle('Goşundylar'),
                          const SizedBox(height: 18),
                          const _AppStoreBtn(icon: Icons.apple_rounded, store: 'App Store', label: 'Ýükle'),
                          const SizedBox(height: 10),
                          const _AppStoreBtn(icon: Icons.android_rounded, store: 'Play Market', label: 'Ýükle'),
                          const SizedBox(height: 24),
                          _SectionTitle('Biz bilen'),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.10),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.white.withOpacity(0.18)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.qr_code_2_rounded, color: Colors.white, size: 32),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Text(
                                    'Mobil app-y\nQR bilen ýükle',
                                    style: TextStyle(
                                      fontFamily: 'Gilroy',
                                      fontSize: 12,
                                      color: Color(0xffA8CEFD),
                                      height: 1.5,
                                    ),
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
                const SizedBox(height: 48),
                Container(height: 1, color: _kDivider),
                const SizedBox(height: 20),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.asset(
                        'assets/image/sanlysahypa.png',
                        width: 22,
                        height: 22,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '© ${DateTime.now().year} Türkmenistanyň Demir Ýol Ulaglary Ministrligi',
                      style: TextStyle(
                        fontFamily: 'Gilroy',
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.80),
                      ),
                    ),
                    const Spacer(),
                    _BottomLink('Gizlinlik syýasaty'),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text('·', style: TextStyle(color: Colors.white.withOpacity(0.60), fontSize: 14)),
                    ),
                    _BottomLink('Ulanmak şertleri'),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text('·', style: TextStyle(color: Colors.white.withOpacity(0.60), fontSize: 14)),
                    ),
                    Text(
                      'Ähli hukuklar goralandyr',
                      style: TextStyle(
                        fontFamily: 'Gilroy',
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.80),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _BottomLink(String text) => InkWell(
      onTap: () {},
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Gilroy',
          fontSize: 12,
          color: Colors.white.withOpacity(0.82),
          decoration: TextDecoration.underline,
          decorationColor: Colors.white.withOpacity(0.45),
        ),
      ),
    );

Widget _SectionTitle(String text) => Text(
      text.toUpperCase(),
      style: TextStyle(
        fontFamily: 'Gilroy',
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: Colors.white.withOpacity(0.72),
        letterSpacing: 1.2,
      ),
    );

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text, this.bold = false});
  final IconData icon;
  final String text;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, color: _kAccent, size: 15),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 13,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
              color: bold ? Colors.white : Colors.white.withOpacity(0.90),
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }
}

class _SocialBtn extends StatelessWidget {
  const _SocialBtn({required this.icon, required this.tooltip});
  final IconData icon;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withOpacity(0.20)),
          ),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
      ),
    );
  }
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks({required this.title, required this.links});
  final String title;
  final List<String> links;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(title),
        const SizedBox(height: 18),
        ...links.map(
          (l) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _FooterLinkItem(l),
          ),
        ),
      ],
    );
  }
}

class _FooterLinkItem extends StatefulWidget {
  const _FooterLinkItem(this.text);
  final String text;

  @override
  State<_FooterLinkItem> createState() => _FooterLinkItemState();
}

class _FooterLinkItemState extends State<_FooterLinkItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {},
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 150),
          style: TextStyle(
            fontFamily: 'Gilroy',
            fontSize: 14,
            color: _hovered ? Colors.white : Colors.white.withOpacity(0.90),
            fontWeight: _hovered ? FontWeight.w600 : FontWeight.w400,
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: _hovered ? 12 : 0,
                height: 2,
                margin: EdgeInsets.only(right: _hovered ? 6 : 0),
                decoration: BoxDecoration(
                  color: _kAccent,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
              Flexible(child: Text(widget.text)),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppStoreBtn extends StatefulWidget {
  const _AppStoreBtn({required this.icon, required this.store, required this.label});
  final IconData icon;
  final String store;
  final String label;

  @override
  State<_AppStoreBtn> createState() => _AppStoreBtnState();
}

class _AppStoreBtnState extends State<_AppStoreBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: _hovered ? Colors.white.withOpacity(0.18) : Colors.white.withOpacity(0.08),
          border: Border.all(
            color: _hovered ? Colors.white.withOpacity(0.55) : Colors.white.withOpacity(0.25),
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(widget.icon, color: Colors.white, size: 26),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.label,
                  style: TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 10,
                    color: Colors.white.withOpacity(0.85),
                  ),
                ),
                Text(
                  widget.store,
                  style: const TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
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
