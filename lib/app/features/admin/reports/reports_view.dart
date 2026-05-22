import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sanly_sahypa/app/product/constants/color_constants.dart';

class ReportsView extends StatefulWidget {
  const ReportsView({super.key});
  @override
  State<ReportsView> createState() => _ReportsViewState();
}

class _ReportsViewState extends State<ReportsView> {
  int _selectedBar = -1;

  static const _months = ['Ýanwar', 'Fewral', 'Mart', 'Aprel', 'Maý', 'Iýn', 'Iÿl', 'Awgust'];
  static const _revenues = [420000.0, 510000.0, 480000.0, 630000.0, 590000.0, 670000.0, 720000.0, 695000.0];
  static const _tickets = [1240.0, 1580.0, 1420.0, 1890.0, 1750.0, 2100.0, 2340.0, 2210.0];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            _RevCard(label: 'Bu aýyñ geliri', value: '590 800 TMT', icon: Icons.trending_up_rounded, color: const Color(0xff3ead2c)),
            const SizedBox(width: 16),
            _RevCard(label: 'Geçen aý', value: '630 200 TMT', icon: Icons.trending_down_rounded, color: const Color(0xffcc3333)),
            const SizedBox(width: 16),
            _RevCard(label: 'Ýyllyk jemi', value: '2 630 000 TMT', icon: Icons.account_balance_wallet_rounded, color: const Color(0xff1946bb)),
            const SizedBox(width: 16),
            _RevCard(label: 'Ortaça günlük', value: '19 600 TMT', icon: Icons.today_rounded, color: const Color(0xffbf7ef3)),
          ]),

          const SizedBox(height: 24),

          // ── Bar chart: monthly revenue ──
          _ChartCard(
            title: 'Aýlyk gelir (TMT)',
            subtitle: 'Son 8 aý',
            child: BarChart(
              BarChartData(
                maxY: 800000,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => const Color(0xff0d1e5e),
                    getTooltipItem: (group, groupIndex, rod, rodIndex) => BarTooltipItem(
                      _months[group.x.toInt()] + '\n' + (rod.toY / 1000).toStringAsFixed(0) + 'k TMT',
                      const TextStyle(fontFamily: 'Gilroy', color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                  touchCallback: (event, response) {
                    if (response?.spot != null) {
                      setState(() => _selectedBar = response!.spot!.touchedBarGroupIndex);
                    } else {
                      setState(() => _selectedBar = -1);
                    }
                  },
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 28,
                    getTitlesWidget: (v, _) {
                      final i = v.toInt();
                      if (i < 0 || i >= _months.length) return const SizedBox.shrink();
                      return Padding(
                          padding: const EdgeInsets.only(top: 6), child: Text(_months[i].substring(0, 3), style: const TextStyle(fontFamily: 'Gilroy', fontSize: 11, color: Color(0xff8892b0))));
                    },
                  )),
                  leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 55,
                    getTitlesWidget: (v, _) => Text((v / 1000).toStringAsFixed(0) + 'k', style: const TextStyle(fontFamily: 'Gilroy', fontSize: 10, color: Color(0xff8892b0))),
                  )),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                gridData: FlGridData(show: true, drawVerticalLine: false, getDrawingHorizontalLine: (_) => const FlLine(color: Color(0xffe8ecf4), strokeWidth: 1)),
                borderData: FlBorderData(show: false),
                barGroups: List.generate(_revenues.length, (i) {
                  final isSelected = i == _selectedBar;
                  return BarChartGroupData(x: i, barRods: [
                    BarChartRodData(
                      toY: _revenues[i],
                      width: 28,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: isSelected ? [const Color(0xff187bff), const Color(0xff0d1e5e)] : [const Color(0xff74B8FF), const Color(0xff1946bb)],
                      ),
                    ),
                  ]);
                }),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ── Line chart: ticket count ──
          _ChartCard(
            title: 'Bilet satyşy (sany)',
            subtitle: 'Son 8 aý',
            child: LineChart(LineChartData(
              gridData: FlGridData(show: true, drawVerticalLine: false, getDrawingHorizontalLine: (_) => const FlLine(color: Color(0xffe8ecf4), strokeWidth: 1)),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 24,
                  getTitlesWidget: (v, _) {
                    final i = v.toInt();
                    if (i < 0 || i >= _months.length) return const SizedBox.shrink();
                    return Padding(
                        padding: const EdgeInsets.only(top: 6), child: Text(_months[i].substring(0, 3), style: const TextStyle(fontFamily: 'Gilroy', fontSize: 11, color: Color(0xff8892b0))));
                  },
                )),
                leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 44,
                  getTitlesWidget: (v, _) => Text(v.toInt().toString(), style: const TextStyle(fontFamily: 'Gilroy', fontSize: 10, color: Color(0xff8892b0))),
                )),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: List.generate(_tickets.length, (i) => FlSpot(i.toDouble(), _tickets[i])),
                  isCurved: true,
                  color: const Color(0xff3ead2c),
                  barWidth: 3,
                  dotData: FlDotData(getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(radius: 5, color: Colors.white, strokeWidth: 2.5, strokeColor: const Color(0xff3ead2c))),
                  belowBarData: BarAreaData(
                      show: true, gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [const Color(0xff3ead2c).withOpacity(0.18), Colors.transparent])),
                ),
              ],
            )),
          ),
        ],
      ),
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({required this.title, required this.subtitle, required this.child});
  final String title, subtitle;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: const Color(0xff1946bb).withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(title, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xff0d1e5e))),
          const Spacer(),
          Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xfff0f4ff), borderRadius: BorderRadius.circular(20)),
              child: Text(subtitle, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 11, color: Color(0xff1946bb), fontWeight: FontWeight.w600))),
        ]),
        const SizedBox(height: 16),
        Expanded(child: child),
      ]),
    );
  }
}

class _RevCard extends StatelessWidget {
  const _RevCard({required this.label, required this.value, required this.icon, required this.color});
  final String label, value;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: color.withOpacity(0.10), blurRadius: 12, offset: const Offset(0, 4))],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 10),
            Text(value, style: TextStyle(fontFamily: 'Gilroy', fontSize: 17, fontWeight: FontWeight.w700, color: color)),
            const SizedBox(height: 3),
            Text(label, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 11, color: Color(0xff8892b0))),
          ]),
        ),
      );
}
