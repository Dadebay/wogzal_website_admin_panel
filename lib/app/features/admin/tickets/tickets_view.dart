import 'package:flutter/material.dart';
import 'package:sanly_sahypa/app/product/constants/color_constants.dart';

class TicketsView extends StatefulWidget {
  const TicketsView({super.key});

  @override
  State<TicketsView> createState() => _TicketsViewState();
}

class _TicketsViewState extends State<TicketsView> {
  final _searchCtrl = TextEditingController();
  int _statusFilter = 0; // 0=all, 1=active, 2=cancelled, 3=used

  static const _statusLabels = ['Hemmesi', 'Aktiw', 'İptal', 'Ulanylan'];
  static const _tickets = [
    _TicketData('TKT-00341', 'Merdan Durdyýew', 'Aşgabat → Mary', '07.05.2026 08:30', 120, 'active'),
    _TicketData('TKT-00340', 'Aýna Meredowa', 'Mary → Türkmenabat', '07.05.2026 10:00', 85, 'active'),
    _TicketData('TKT-00339', 'Serdar Berdiýew', 'Aşgabat → Balkanabat', '06.05.2026 16:00', 200, 'used'),
    _TicketData('TKT-00338', 'Ogulgerek Aşyrowa', 'Türkmenabat → Aşgabat', '06.05.2026 14:30', 160, 'used'),
    _TicketData('TKT-00337', 'Gurban Söýünow', 'Aşgabat → Daşoguz', '06.05.2026 09:00', 180, 'cancelled'),
    _TicketData('TKT-00336', 'Leýli Annaýewa', 'Mary → Aşgabat', '05.05.2026 11:00', 120, 'active'),
    _TicketData('TKT-00335', 'Döwlet Myradow', 'Balkanabat → Aşgabat', '05.05.2026 07:45', 200, 'used'),
    _TicketData('TKT-00334', 'Mähri Hojamyradowa', 'Aşgabat → Türkmenbaşy', '04.05.2026 06:00', 240, 'cancelled'),
  ];

  List<_TicketData> get _filtered {
    final statusMap = ['', 'active', 'cancelled', 'used'];
    final filter = statusMap[_statusFilter];
    return _tickets.where((t) {
      final matchStatus = filter.isEmpty || t.status == filter;
      final q = _searchCtrl.text.toLowerCase();
      final matchSearch = q.isEmpty || t.id.toLowerCase().contains(q) || t.passengerName.toLowerCase().contains(q) || t.route.toLowerCase().contains(q);
      return matchStatus && matchSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Toolbar
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Bilet ID, ýolagçy ady ýa-da ugur boýunça gözle...',
                    hintStyle: const TextStyle(fontFamily: 'Gilroy', fontSize: 14),
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey[200]!),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey[200]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: ColorConstants.kPrimaryColor),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download_rounded, size: 18),
                label: const Text('Excel', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w600)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff3ead2c),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Status filter chips
          Row(
            children: List.generate(
              _statusLabels.length,
              (i) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(
                    _statusLabels[i],
                    style: TextStyle(
                      fontFamily: 'Gilroy',
                      fontWeight: FontWeight.w600,
                      color: _statusFilter == i ? Colors.white : const Color(0xff0d1e5e),
                    ),
                  ),
                  selected: _statusFilter == i,
                  onSelected: (_) => setState(() => _statusFilter = i),
                  selectedColor: ColorConstants.kPrimaryColor,
                  backgroundColor: Colors.white,
                  checkmarkColor: Colors.white,
                  side: BorderSide(color: _statusFilter == i ? Colors.transparent : Colors.grey[300]!),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Table
          Expanded(
            child: Container(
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
                children: [
                  // Table header
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    decoration: const BoxDecoration(
                      color: Color(0xfff0f4ff),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    child: const Row(
                      children: [
                        _Header('Bilet ID', flex: 2),
                        _Header('Ýolagçy', flex: 3),
                        _Header('Ugur', flex: 3),
                        _Header('Sene / Wagt', flex: 3),
                        _Header('Baha (TMT)', flex: 2),
                        _Header('Ýagdaý', flex: 2),
                        _Header('', flex: 1),
                      ],
                    ),
                  ),
                  // Rows
                  Expanded(
                    child: ListView.separated(
                      itemCount: _filtered.length,
                      separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xffe8ecf4)),
                      itemBuilder: (ctx, i) => _TicketRow(ticket: _filtered[i]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketData {
  const _TicketData(this.id, this.passengerName, this.route, this.dateTime, this.price, this.status);
  final String id;
  final String passengerName;
  final String route;
  final String dateTime;
  final int price;
  final String status;
}

class _Header extends StatelessWidget {
  const _Header(this.text, {required this.flex});
  final String text;
  final int flex;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Gilroy',
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: Color(0xff8892b0),
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _TicketRow extends StatelessWidget {
  const _TicketRow({required this.ticket});
  final _TicketData ticket;

  Color get _statusColor {
    switch (ticket.status) {
      case 'active':
        return const Color(0xff3ead2c);
      case 'cancelled':
        return Colors.red;
      case 'used':
        return const Color(0xff8892b0);
      default:
        return Colors.grey;
    }
  }

  String get _statusLabel {
    switch (ticket.status) {
      case 'active':
        return 'Aktiw';
      case 'cancelled':
        return 'İptal';
      case 'used':
        return 'Ulanylan';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              ticket.id,
              style: const TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: ColorConstants.kPrimaryColor,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              ticket.passengerName,
              style: const TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xff0d1e5e),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              ticket.route,
              style: const TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 13,
                color: Color(0xff555f7e),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              ticket.dateTime,
              style: const TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 13,
                color: Color(0xff555f7e),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '${ticket.price} TMT',
              style: const TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xff0d1e5e),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _statusColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _statusLabel,
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: _statusColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert_rounded, color: Color(0xff8892b0), size: 20),
              onSelected: (val) {},
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'view', child: Text('Görüntüle', style: TextStyle(fontFamily: 'Gilroy'))),
                PopupMenuItem(value: 'cancel', child: Text('İptal et', style: TextStyle(fontFamily: 'Gilroy', color: Colors.red))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
