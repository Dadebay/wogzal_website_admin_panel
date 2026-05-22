import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:sanly_sahypa/app/product/constants/color_constants.dart';

class StationsView extends StatefulWidget {
  const StationsView({super.key});
  @override
  State<StationsView> createState() => _StationsViewState();
}

class _StationsViewState extends State<StationsView> {
  _StationData? _selected;

  static const _stations = [
    _StationData('Aşgabat Baş Wokzal', 'Aşgabat', 12, 8, 'active', 3200, 84320, 2, 0),
    _StationData('Mary', 'Mary welaýaty', 6, 4, 'active', 890, 22400, 0, 1),
    _StationData('Türkmenabat', 'Lebap welaýaty', 8, 5, 'active', 620, 15800, 1, 0),
    _StationData('Balkanabat', 'Balkan welaýaty', 5, 3, 'active', 340, 8900, 0, 0),
    _StationData('Daşoguz', 'Daşoguz welaýaty', 4, 2, 'active', 280, 7200, 0, 0),
    _StationData('Türkmenbaşy', 'Balkan welaýaty', 3, 2, 'maintenance', 120, 3100, 3, 2),
    _StationData('Serhetabat', 'Mary welaýaty', 2, 1, 'active', 95, 2400, 0, 0),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // left: list
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              // summary row
              Row(children: [
                _SummaryCard(icon: Icons.location_on_rounded, label: 'Jemi Stansiýa', value: '9', color: const Color(0xff1946bb)),
                const SizedBox(width: 16),
                _SummaryCard(icon: Icons.storefront_rounded, label: 'Jemi Kassa', value: '35', color: const Color(0xff3ead2c)),
                const SizedBox(width: 16),
                _SummaryCard(icon: Icons.build_rounded, label: 'Tehniki hyzmat', value: '1', color: const Color(0xffffc107)),
                const SizedBox(width: 16),
                _SummaryCard(icon: Icons.people_rounded, label: 'Günlük ýolagçy', value: '3 891', color: const Color(0xffbf7ef3)),
              ]),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 1.4),
                  itemCount: _stations.length,
                  itemBuilder: (ctx, i) => GestureDetector(
                    onTap: () => setState(() => _selected = _stations[i]),
                    child: _StationCard(station: _stations[i], isSelected: _selected == _stations[i]),
                  ),
                ),
              ),
            ]),
          ),
        ),
        // right: detail panel
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: _selected != null ? 340 : 0,
          child: _selected == null ? const SizedBox.shrink() : _DetailPanel(station: _selected!, onClose: () => setState(() => _selected = null)),
        ),
      ],
    );
  }
}

class _DetailPanel extends StatelessWidget {
  const _DetailPanel({required this.station, required this.onClose});
  final _StationData station;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 24, 24, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: const Color(0xff1946bb).withOpacity(0.10), blurRadius: 20, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // header
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xff0d1e5e), Color(0xff1946bb)]),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Row(children: [
            HugeIcon(icon: HugeIcons.strokeRoundedTrain01, color: Colors.white, size: 24),
            const SizedBox(width: 12),
            Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(station.name, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              Text(station.region, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 12, color: Colors.white70)),
            ])),
            IconButton(icon: const Icon(Icons.close_rounded, color: Colors.white70), onPressed: onClose),
          ]),
        ),
        Expanded(
            child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // status badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: station.status == 'active' ? const Color(0xffdcffce) : const Color(0xfffff3cd), borderRadius: BorderRadius.circular(20)),
              child: Text(station.status == 'active' ? '✓ Işleýär' : '⚠ Tehniki hyzmat',
                  style: TextStyle(fontFamily: 'Gilroy', fontSize: 12, fontWeight: FontWeight.w700, color: station.status == 'active' ? const Color(0xff3ead2c) : const Color(0xffcc8800))),
            ),
            const SizedBox(height: 20),

            // earnings
            _DetailSection(title: 'Girdeji'),
            _DetailRow(icon: HugeIcons.strokeRoundedMoneyBag01, label: "Günlük girdeji", value: station.dailyRevenue.toString() + ' TMT', color: const Color(0xff3ead2c)),
            _DetailRow(icon: HugeIcons.strokeRoundedCalendar01, label: "Aýlyk girdeji", value: (station.dailyRevenue * 30).toString() + ' TMT', color: const Color(0xff187bff)),
            const SizedBox(height: 16),

            // traffic
            _DetailSection(title: 'Ýolagçy traffigi'),
            _DetailRow(icon: HugeIcons.strokeRoundedUserGroup, label: "Günlük ýolagçy", value: station.dailyPassengers.toString(), color: const Color(0xff1946bb)),
            _DetailRow(icon: HugeIcons.strokeRoundedTrain01, label: "Peron sany", value: station.platforms.toString(), color: const Color(0xff8b5cf6)),
            _DetailRow(icon: HugeIcons.strokeRoundedStore01, label: "Kassa sany", value: station.kassa.toString(), color: const Color(0xff187bff)),

            // errors section
            if (station.errors > 0 || station.criticalErrors > 0) ...[
              const SizedBox(height: 16),
              _DetailSection(title: 'Ulgam ýagdaýy'),
              if (station.criticalErrors > 0)
                _DetailRow(icon: HugeIcons.strokeRoundedAlertDiamond, label: "Möhüm ýalňyşlyk", value: station.criticalErrors.toString() + ' sany', color: Colors.red, highlight: true),
              if (station.errors > 0) _DetailRow(icon: HugeIcons.strokeRoundedAlert01, label: "Duýduryş", value: station.errors.toString() + ' sany', color: const Color(0xffffc107)),
            ] else ...[
              const SizedBox(height: 16),
              _DetailSection(title: 'Ulgam ýagdaýy'),
              _DetailRow(icon: HugeIcons.strokeRoundedCheckmarkCircle01, label: "Ulgam ýagdaýy", value: "Kadaly işleýär", color: const Color(0xff3ead2c)),
            ],
          ]),
        )),
      ]),
    );
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({required this.title});
  final String title;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(title, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xff0d1e5e))),
      );
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.label, required this.value, required this.color, this.highlight = false});
  final IconData icon;
  final String label, value;
  final Color color;
  final bool highlight;
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: highlight ? Colors.red.withOpacity(0.06) : color.withOpacity(0.06),
          borderRadius: BorderRadius.circular(10),
          border: highlight ? Border.all(color: Colors.red.withOpacity(0.25)) : null,
        ),
        child: Row(children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: TextStyle(fontFamily: 'Gilroy', fontSize: 12, color: Colors.grey[700]))),
          Text(value, style: TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w700, color: color)),
        ]),
      );
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.icon, required this.label, required this.value, required this.color});
  final IconData icon;
  final String label, value;
  final Color color;
  @override
  Widget build(BuildContext context) => Expanded(
          child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: color.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Row(children: [
          Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
              child: Center(child: HugeIcon(icon: icon, color: color, size: 22))),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Text(value, style: TextStyle(fontFamily: 'Gilroy', fontSize: 20, fontWeight: FontWeight.w900, color: color)),
            Text(label, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 11, color: Color(0xff8892b0))),
          ]),
        ]),
      ));
}

class _StationCard extends StatelessWidget {
  const _StationCard({required this.station, required this.isSelected});
  final _StationData station;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    final isActive = station.status == 'active';
    final hasError = station.errors > 0 || station.criticalErrors > 0;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected
              ? const Color(0xff1946bb)
              : hasError
                  ? Colors.orange.withOpacity(0.5)
                  : Colors.transparent,
          width: isSelected ? 2 : 1.5,
        ),
        boxShadow: [BoxShadow(color: const Color(0xff1946bb).withOpacity(isSelected ? 0.15 : 0.06), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const HugeIcon(icon: HugeIcons.strokeRoundedTrain01, color: ColorConstants.kPrimaryColor, size: 22),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: isActive ? const Color(0xffdcffce) : const Color(0xfffff3cd), borderRadius: BorderRadius.circular(20)),
            child: Text(isActive ? 'Işleýär' : 'Tehniki hyzmat',
                style: TextStyle(fontFamily: 'Gilroy', fontSize: 10, fontWeight: FontWeight.w700, color: isActive ? const Color(0xff3ead2c) : const Color(0xffcc8800))),
          ),
        ]),
        const SizedBox(height: 10),
        Text(station.name, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xff0d1e5e))),
        Text(station.region, style: TextStyle(fontFamily: 'Gilroy', fontSize: 11, color: Colors.grey[500])),
        const Spacer(),
        Row(children: [
          HugeIcon(icon: HugeIcons.strokeRoundedGrid, size: 13, color: Colors.grey[500]!),
          const SizedBox(width: 4),
          Text(station.platforms.toString() + ' peron', style: TextStyle(fontFamily: 'Gilroy', fontSize: 11, color: Colors.grey[600])),
          const SizedBox(width: 12),
          HugeIcon(icon: HugeIcons.strokeRoundedStore01, size: 13, color: Colors.grey[500]!),
          const SizedBox(width: 4),
          Text(station.kassa.toString() + ' kassa', style: TextStyle(fontFamily: 'Gilroy', fontSize: 11, color: Colors.grey[600])),
          if (hasError) ...[
            const Spacer(),
            HugeIcon(icon: HugeIcons.strokeRoundedAlert01, size: 14, color: station.criticalErrors > 0 ? Colors.red : Colors.orange),
            const SizedBox(width: 3),
            Text((station.errors + station.criticalErrors).toString(), style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: station.criticalErrors > 0 ? Colors.red : Colors.orange)),
          ],
        ]),
      ]),
    );
  }
}

class _StationData {
  const _StationData(this.name, this.region, this.platforms, this.kassa, this.status, this.dailyPassengers, this.dailyRevenue, this.errors, this.criticalErrors);
  final String name, region, status;
  final int platforms, kassa, dailyPassengers, dailyRevenue, errors, criticalErrors;
}
