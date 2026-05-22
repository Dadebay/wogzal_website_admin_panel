import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:sanly_sahypa/app/product/constants/color_constants.dart';

class SchedulesView extends StatefulWidget {
  const SchedulesView({super.key});
  @override
  State<SchedulesView> createState() => _SchedulesViewState();
}

class _SchedulesViewState extends State<SchedulesView> {
  bool _showMap = false;

  static const _schedules = [
    _ScheduleData('T-012', 'Aşgabat', 'Mary', '06:30', '10:45', 'onTime', 234, 12),
    _ScheduleData('T-007', 'Mary', 'Türkmenabat', '08:00', '14:20', 'delayed', 189, 14),
    _ScheduleData('T-019', 'Türkmenabat', 'Aşgabat', '07:15', '13:30', 'onTime', 210, 0),
    _ScheduleData('T-003', 'Balkanabat', 'Aşgabat', '05:00', '11:00', 'cancelled', 0, 0),
    _ScheduleData('T-025', 'Aşgabat', 'Türkmenbaşy', '09:00', '18:30', 'onTime', 156, 0),
    _ScheduleData('T-031', 'Daşoguz', 'Aşgabat', '10:00', '19:45', 'onTime', 178, 0),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(children: [
        // Stats
        Row(children: const [
          _SchedStat(label: 'Jemi Sefer', value: '18', color: Color(0xff1946bb)),
          SizedBox(width: 16),
          _SchedStat(label: 'Wagtynda', value: '14', color: Color(0xff3ead2c)),
          SizedBox(width: 16),
          _SchedStat(label: 'Giçikdirmeli', value: '3', color: Color(0xffffc107)),
          SizedBox(width: 16),
          _SchedStat(label: 'Ýatyryldy', value: '1', color: Colors.red),
        ]),
        const SizedBox(height: 16),

        // Toggle row
        Row(children: [
          const Spacer(),
          _ToggleBtn(label: 'Sanawy görkez', icon: Icons.list_rounded, active: !_showMap, onTap: () => setState(() => _showMap = false)),
          const SizedBox(width: 10),
          _ToggleBtn(label: 'Haritada görkez', icon: Icons.map_rounded, active: _showMap, onTap: () => setState(() => _showMap = true)),
        ]),
        const SizedBox(height: 16),

        Expanded(child: _showMap ? const _MapView() : _TableView(schedules: _schedules)),
      ]),
    );
  }
}

// ──────────────── MAP VIEW ────────────────────────────────────────────────────
class _MapView extends StatelessWidget {
  const _MapView();

  // Station coords in Turkmenistan
  static const _stations = {
    'Aşgabat': LatLng(37.9601, 58.3261),
    'Mary': LatLng(37.5940, 61.8305),
    'Türkmenabat': LatLng(39.0833, 63.5667),
    'Balkanabat': LatLng(39.5139, 54.3667),
    'Daşoguz': LatLng(41.8333, 59.9667),
    'Türkmenbaşy': LatLng(40.0000, 52.9667),
    'Serhetabat': LatLng(35.2833, 62.3500),
  };

  static const _routes = [
    _RouteData('T-012', 'Aşgabat', 'Mary', 'onTime', '06:30→10:45'),
    _RouteData('T-007', 'Mary', 'Türkmenabat', 'delayed', '08:00→14:20'),
    _RouteData('T-019', 'Türkmenabat', 'Aşgabat', 'onTime', '07:15→13:30'),
    _RouteData('T-003', 'Balkanabat', 'Aşgabat', 'cancelled', '05:00→11:00'),
    _RouteData('T-025', 'Aşgabat', 'Türkmenbaşy', 'onTime', '09:00→18:30'),
    _RouteData('T-031', 'Daşoguz', 'Aşgabat', 'onTime', '10:00→19:45'),
  ];

  Color _routeColor(String status) {
    switch (status) {
      case 'onTime':
        return const Color(0xff3ead2c);
      case 'delayed':
        return const Color(0xffffc107);
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final polylines = _routes.map((r) {
      final from = _stations[r.from]!;
      final to = _stations[r.to]!;
      return Polyline(
        points: [from, to],
        color: _routeColor(r.status),
        strokeWidth: 3.5,
        pattern: r.status == 'cancelled' ? StrokePattern.dashed(segments: [8, 6]) : const StrokePattern.solid(),
      );
    }).toList();

    final markers = _stations.entries
        .map((e) => Marker(
              point: e.value,
              width: 120,
              height: 60,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xff0d1e5e),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 6, offset: const Offset(0, 2))],
                  ),
                  child: Text(e.key, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                ),
                Container(width: 2, height: 6, color: const Color(0xff0d1e5e)),
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Color(0xff1946bb), blurRadius: 4)]),
                  child: Container(margin: const EdgeInsets.all(2), decoration: const BoxDecoration(color: Color(0xff1946bb), shape: BoxShape.circle)),
                ),
              ]),
            ))
        .toList();

    // Train markers (midpoints)
    final trainMarkers = _routes.where((r) => r.status != 'cancelled').map((r) {
      final from = _stations[r.from]!;
      final to = _stations[r.to]!;
      final mid = LatLng((from.latitude + to.latitude) / 2, (from.longitude + to.longitude) / 2);
      return Marker(
        point: mid,
        width: 120,
        height: 50,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: _routeColor(r.status),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.train_rounded, color: Colors.white, size: 10),
              const SizedBox(width: 3),
              Text(r.id, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white)),
            ]),
          ),
          Container(width: 2, height: 5, color: _routeColor(r.status)),
          Container(width: 8, height: 8, decoration: BoxDecoration(color: _routeColor(r.status), shape: BoxShape.circle)),
        ]),
      );
    }).toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(children: [
        FlutterMap(
          options: const MapOptions(
            initialCenter: LatLng(39.0, 59.0),
            initialZoom: 6.0,
            minZoom: 5,
            maxZoom: 12,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://map.ayterek.com/tile/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.wogzal.admin',
            ),
            PolylineLayer(polylines: polylines),
            MarkerLayer(markers: markers),
            MarkerLayer(markers: trainMarkers),
          ],
        ),
        // Legend
        Positioned(
          bottom: 16,
          right: 16,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 12, offset: const Offset(0, 4))],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              const Text('Ýagdaý', style: TextStyle(fontFamily: 'Gilroy', fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xff0d1e5e))),
              const SizedBox(height: 8),
              _LegendItem(color: const Color(0xff3ead2c), label: 'Wagtynda'),
              _LegendItem(color: const Color(0xffffc107), label: 'Giçikdirmeli'),
              _LegendItem(color: Colors.red, label: 'Ýatyryldy'),
            ]),
          ),
        ),
      ]),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});
  final Color color;
  final String label;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 5),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 16, height: 3, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(fontFamily: 'Gilroy', fontSize: 11, color: Colors.grey[700])),
        ]),
      );
}

// ──────────────── TABLE VIEW ──────────────────────────────────────────────────
class _TableView extends StatelessWidget {
  const _TableView({required this.schedules});
  final List<_ScheduleData> schedules;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: const Color(0xff1946bb).withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xfff8faff),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
          ),
          child: const Row(children: [
            SizedBox(width: 80, child: Text('Sefer ID', style: _h)),
            SizedBox(width: 220, child: Text('Ugur', style: _h)),
            SizedBox(width: 120, child: Text('Ugraýyş', style: _h)),
            SizedBox(width: 120, child: Text('Baryş wagty', style: _h)),
            SizedBox(width: 200, child: Text('Dolulyk', style: _h)),
            SizedBox(width: 120, child: Text('Giçikme', style: _h)),
            Expanded(child: Text('Ýagdaý', style: _h)),
          ]),
        ),
        Expanded(
            child: ListView.separated(
          itemCount: schedules.length,
          separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey[100]),
          itemBuilder: (ctx, i) => _ScheduleRow(s: schedules[i]),
        )),
      ]),
    );
  }

  static const _h = TextStyle(fontFamily: 'Gilroy', fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xff8892b0));
}

class _ScheduleRow extends StatefulWidget {
  const _ScheduleRow({required this.s});
  final _ScheduleData s;
  @override
  State<_ScheduleRow> createState() => _ScheduleRowState();
}

class _ScheduleRowState extends State<_ScheduleRow> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    final s = widget.s;
    Color color;
    String label;
    switch (s.status) {
      case 'onTime':
        color = const Color(0xff3ead2c);
        label = 'Wagtynda';
        break;
      case 'delayed':
        color = const Color(0xffffc107);
        label = 'Giçikdirmeli';
        break;
      case 'cancelled':
        color = Colors.red;
        label = 'Ýatyryldy';
        break;
      default:
        color = Colors.grey;
        label = 'Näbelli';
    }
    final fill = s.passengers == 0 ? 0.0 : (s.passengers / 300.0).clamp(0.0, 1.0);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        color: _hovered ? const Color(0xfff0f4ff) : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(children: [
          SizedBox(width: 80, child: Text(s.id, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xff1946bb)))),
          SizedBox(
              width: 220,
              child: Row(children: [
                Text(s.from, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w600)),
                const Padding(padding: EdgeInsets.symmetric(horizontal: 6), child: Icon(Icons.arrow_forward_rounded, size: 14, color: Color(0xff8892b0))),
                Text(s.to, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w600)),
              ])),
          SizedBox(width: 120, child: Text(s.departure, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13))),
          SizedBox(width: 120, child: Text(s.arrival, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13))),
          SizedBox(
              width: 200,
              child: s.passengers == 0
                  ? Text('—', style: TextStyle(color: Colors.grey[400]))
                  : Row(children: [
                      SizedBox(
                          width: 90,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(value: fill, backgroundColor: const Color(0xffe8ecf4), color: ColorConstants.kPrimaryColor, minHeight: 6),
                          )),
                      const SizedBox(width: 8),
                      Text('${s.passengers}', style: const TextStyle(fontFamily: 'Gilroy', fontSize: 12)),
                    ])),
          SizedBox(
              width: 120,
              child: s.delayMinutes == 0
                  ? Text('—', style: TextStyle(color: Colors.grey[400]))
                  : Text('+${s.delayMinutes} dk', style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xffffc107)))),
          Expanded(
              child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
            child: Text(label, style: TextStyle(fontFamily: 'Gilroy', fontSize: 12, fontWeight: FontWeight.w700, color: color), textAlign: TextAlign.center),
          )),
        ]),
      ),
    );
  }
}

class _RouteData {
  const _RouteData(this.id, this.from, this.to, this.status, this.time);
  final String id, from, to, status, time;
}

class _ToggleBtn extends StatelessWidget {
  const _ToggleBtn({required this.label, required this.icon, required this.active, required this.onTap});
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: active ? const Color(0xff1946bb) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: active ? Colors.transparent : Colors.grey.shade300),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 16, color: active ? Colors.white : const Color(0xff0d1e5e)),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w600, color: active ? Colors.white : const Color(0xff0d1e5e))),
          ]),
        ),
      );
}

class _SchedStat extends StatelessWidget {
  const _SchedStat({required this.label, required this.value, required this.color});
  final String label, value;
  final Color color;
  @override
  Widget build(BuildContext context) => Expanded(
          child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: color.withOpacity(0.10), blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Row(children: [
          Container(width: 4, height: 40, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, style: TextStyle(fontFamily: 'Gilroy', fontSize: 24, fontWeight: FontWeight.w900, color: color)),
            Text(label, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 12, color: Color(0xff8892b0))),
          ]),
        ]),
      ));
}

class _ScheduleData {
  const _ScheduleData(this.id, this.from, this.to, this.departure, this.arrival, this.status, this.passengers, this.delayMinutes);
  final String id, from, to, departure, arrival, status;
  final int passengers, delayMinutes;
}
