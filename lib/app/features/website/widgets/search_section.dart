import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';

class SearchSection extends StatefulWidget {
  const SearchSection({super.key});

  @override
  State<SearchSection> createState() => _SearchSectionState();
}

class _SearchSectionState extends State<SearchSection> {
  int _tripType = 0;
  int _passengers = 1;
  String? _from;
  String? _to;
  DateTime _date = DateTime.now();

  static const _stations = [
    'A\u015fgabat',
    'Mary',
    'T\u00fcrkmenabat',
    'Balkanabat',
    'Da\u015foguz',
    'T\u00fcrkmenba\u015fy',
  ];

  static const _months = [
    '\u00ddanwar',
    'Fewral',
    'Mart',
    'Aprel',
    'Ma\u00fd',
    '\u0130\u00fdun',
    '\u0130\u00fdul',
    'Awgust',
    'Sent\u00fdabr',
    'Okt\u00fdabr',
    'No\u00fdabr',
    'Dekabr',
  ];

  String _fmt(DateTime d) => '${d.day} ${_months[d.month - 1]}, ${d.year}';

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff1946bb).withOpacity(0.14),
            blurRadius: 48,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Tab bar ─────────────────────────────────────────────────────
          Container(
            decoration: const BoxDecoration(
              color: Color(0xfff4f7ff),
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Row(
              children: [
                _TabBtn(
                  label: 'Bir tarap',
                  icon: Icons.arrow_right_alt_rounded,
                  selected: _tripType == 0,
                  onTap: () => setState(() => _tripType = 0),
                ),
                _TabBtn(
                  label: 'Baryp-geli\u015f',
                  icon: Icons.compare_arrows_rounded,
                  selected: _tripType == 1,
                  onTap: () => setState(() => _tripType = 1),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.undo_rounded, size: 15, color: Color(0xff9aaac8)),
                    label: const Text(
                      'Biletleri yzyna ga\u00fdtarmak',
                      style: TextStyle(
                        color: Color(0xff9aaac8),
                        fontFamily: 'Gilroy',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Main form ───────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              children: [
                // Row: From | Swap | To | Date | Passengers
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // From
                    Expanded(
                      flex: 28,
                      child: _FieldBox(
                        label: 'Nireden',
                        icon: Icons.radio_button_checked_rounded,
                        iconColor: const Color(0xff1946bb),
                        child: _StationPicker(
                          value: _from,
                          hint: 'Ugu\u00f1 \u00fda\u00fdyny sayla\u00f1',
                          stations: _stations,
                          onChanged: (v) => setState(() => _from = v),
                        ),
                      ),
                    ),

                    // Swap button
                    Padding(
                      padding: const EdgeInsets.only(top: 22, left: 6, right: 6),
                      child: _SwapBtn(
                        onTap: () {
                          final tmp = _from;
                          setState(() {
                            _from = _to;
                            _to = tmp;
                          });
                        },
                      ),
                    ),

                    // To
                    Expanded(
                      flex: 28,
                      child: _FieldBox(
                        label: 'Nir\u00e4',
                        icon: Icons.location_on_rounded,
                        iconColor: const Color(0xffE65100),
                        child: _StationPicker(
                          value: _to,
                          hint: 'Baryljak \u00fda\u00fdy sayla\u00f1',
                          stations: _stations,
                          onChanged: (v) => setState(() => _to = v),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    // Departure date
                    Expanded(
                      flex: 24,
                      child: _FieldBox(
                        label: 'Ugru\u015f senesi',
                        icon: Icons.calendar_month_rounded,
                        iconColor: const Color(0xff187bff),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () async {
                            final p = await showDatePicker(
                              context: context,
                              initialDate: _date,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 90)),
                              builder: (ctx, child) => Theme(
                                data: Theme.of(ctx).copyWith(
                                  colorScheme: const ColorScheme.light(
                                    primary: Color(0xff1946bb),
                                  ),
                                ),
                                child: child!,
                              ),
                            );
                            if (p != null) setState(() => _date = p);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _fmt(_date),
                                  style: const TextStyle(
                                    fontFamily: 'Gilroy',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff0d1e5e),
                                  ),
                                ),
                                Row(
                                  children: [
                                    _DayArrow(
                                      icon: Icons.chevron_left,
                                      onTap: () {
                                        if (_date.isAfter(DateTime.now())) {
                                          setState(() => _date = _date.subtract(const Duration(days: 1)));
                                        }
                                      },
                                    ),
                                    const SizedBox(width: 2),
                                    _DayArrow(
                                      icon: Icons.chevron_right,
                                      onTap: () => setState(() => _date = _date.add(const Duration(days: 1))),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    // Passengers
                    Expanded(
                      flex: 20,
                      child: _FieldBox(
                        label: 'Ýolagçylar',
                        icon: Icons.people_alt_rounded,
                        iconColor: const Color(0xff00a67e),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _CountBtn(
                                icon: Icons.remove,
                                onTap: () {
                                  if (_passengers > 1) setState(() => _passengers--);
                                },
                              ),
                              Column(
                                children: [
                                  Text(
                                    '$_passengers',
                                    style: const TextStyle(
                                      fontFamily: 'Gilroy',
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xff0d1e5e),
                                    ),
                                  ),
                                  Text(
                                    '\u00fdolag\u00e7y',
                                    style: TextStyle(
                                      fontFamily: 'Gilroy',
                                      fontSize: 11,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
                              _CountBtn(
                                icon: Icons.add,
                                onTap: () {
                                  if (_passengers < 9) setState(() => _passengers++);
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // Search button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: _SearchBtn(onTap: () => Get.toNamed(AppRoutes.ticketResults)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widgets
// ─────────────────────────────────────────────────────────────────────────────

class _TabBtn extends StatelessWidget {
  const _TabBtn({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: selected
              ? const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  bottomRight: Radius.circular(12),
                )
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 17,
              color: selected ? const Color(0xff1946bb) : const Color(0xff9aaac8),
            ),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 13,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? const Color(0xff0d1e5e) : const Color(0xff9aaac8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldBox extends StatelessWidget {
  const _FieldBox({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.child,
  });
  final String label;
  final IconData icon;
  final Color iconColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
      decoration: BoxDecoration(
        color: const Color(0xfff8f9fe),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xffe8ecf8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 13, color: iconColor),
              const SizedBox(width: 5),
              Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff9aaac8),
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          child,
        ],
      ),
    );
  }
}

class _StationPicker extends StatelessWidget {
  const _StationPicker({
    required this.value,
    required this.hint,
    required this.stations,
    required this.onChanged,
  });
  final String? value;
  final String hint;
  final List<String> stations;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: value,
        hint: Text(
          hint,
          style: const TextStyle(
            fontFamily: 'Gilroy',
            fontSize: 14,
            color: Color(0xffb8c2d8),
          ),
        ),
        isExpanded: true,
        icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: Color(0xffb8c2d8)),
        style: const TextStyle(
          fontFamily: 'Gilroy',
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: Color(0xff0d1e5e),
        ),
        dropdownColor: Colors.white,
        borderRadius: BorderRadius.circular(14),
        items: stations
            .map((s) => DropdownMenuItem(
                  value: s,
                  child: Text(s),
                ))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}

class _SwapBtn extends StatefulWidget {
  const _SwapBtn({required this.onTap});
  final VoidCallback onTap;

  @override
  State<_SwapBtn> createState() => _SwapBtnState();
}

class _SwapBtnState extends State<_SwapBtn> {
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
          duration: const Duration(milliseconds: 150),
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: _h ? const Color(0xff1946bb) : const Color(0xffe8eeff),
            shape: BoxShape.circle,
            boxShadow: _h
                ? [
                    BoxShadow(
                      color: const Color(0xff1946bb).withOpacity(0.35),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    )
                  ]
                : [],
          ),
          child: Icon(
            Icons.swap_horiz_rounded,
            color: _h ? Colors.white : const Color(0xff1946bb),
            size: 20,
          ),
        ),
      ),
    );
  }
}

class _DayArrow extends StatelessWidget {
  const _DayArrow({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: const Color(0xffe8eeff),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16, color: const Color(0xff1946bb)),
      ),
    );
  }
}

class _CountBtn extends StatefulWidget {
  const _CountBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  State<_CountBtn> createState() => _CountBtnState();
}

class _CountBtnState extends State<_CountBtn> {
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
          duration: const Duration(milliseconds: 130),
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: _h ? const Color(0xff1946bb) : const Color(0xffe8eeff),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(widget.icon, size: 16, color: _h ? Colors.white : const Color(0xff1946bb)),
        ),
      ),
    );
  }
}

class _SearchBtn extends StatefulWidget {
  const _SearchBtn({required this.onTap});
  final VoidCallback onTap;

  @override
  State<_SearchBtn> createState() => _SearchBtnState();
}

class _SearchBtnState extends State<_SearchBtn> {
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
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _h ? [const Color(0xff1155E8), const Color(0xff0A3DB5)] : [const Color(0xff1946bb), const Color(0xff187bff)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff1946bb).withOpacity(_h ? 0.50 : 0.28),
                blurRadius: _h ? 28 : 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_rounded, color: Colors.white.withOpacity(0.90), size: 22),
              const SizedBox(width: 10),
              const Text(
                'G\u00f6zle — Bilet tap',
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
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
