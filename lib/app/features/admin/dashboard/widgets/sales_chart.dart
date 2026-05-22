import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/dashboard_controller.dart';
import 'package:sanly_sahypa/app/product/constants/color_constants.dart';

class SalesChartWidget extends StatefulWidget {
  const SalesChartWidget({super.key});

  @override
  State<SalesChartWidget> createState() => _SalesChartWidgetState();
}

class _SalesChartWidgetState extends State<SalesChartWidget> {
  int _touchedIndex = -1;
  static const _days = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<DashboardController>();

    return Container(
      padding: const EdgeInsets.all(20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Hepdelik bilet satyşy',
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff0d1e5e),
                ),
              ),
              const Spacer(),
              _PeriodChip(label: 'Hepde', selected: true),
              const SizedBox(width: 6),
              _PeriodChip(label: 'Aý'),
              const SizedBox(width: 6),
              _PeriodChip(label: 'Ýyl'),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Obx(() {
              final sales = ctrl.weeklySales;
              if (sales.isEmpty) return const SizedBox.shrink();
              final maxY = sales.reduce((a, b) => a > b ? a : b) * 1.2;

              return BarChart(
                BarChartData(
                  maxY: maxY,
                  barTouchData: BarTouchData(
                    touchCallback: (event, response) {
                      setState(() {
                        if (response == null || response.spot == null) {
                          _touchedIndex = -1;
                        } else {
                          _touchedIndex = response.spot!.touchedBarGroupIndex;
                        }
                      });
                    },
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '${rod.toY.toInt()}\nbilet',
                          const TextStyle(
                            fontFamily: 'Gilroy',
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final i = value.toInt();
                          if (i < 0 || i >= _days.length) return const SizedBox.shrink();
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              _days[i],
                              style: TextStyle(
                                fontFamily: 'Gilroy',
                                fontSize: 12,
                                fontWeight: i == _touchedIndex ? FontWeight.w700 : FontWeight.w400,
                                color: i == _touchedIndex ? ColorConstants.kPrimaryColor : const Color(0xff8892b0),
                              ),
                            ),
                          );
                        },
                        reservedSize: 28,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 48,
                        getTitlesWidget: (value, meta) => Text(
                          value >= 1000 ? '${(value / 1000).toStringAsFixed(1)}k' : value.toInt().toString(),
                          style: const TextStyle(
                            fontFamily: 'Gilroy',
                            fontSize: 11,
                            color: Color(0xff8892b0),
                          ),
                        ),
                      ),
                    ),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: const Color(0xffe8ecf4),
                      strokeWidth: 1,
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: List.generate(sales.length, (i) {
                    final isToday = i == 5; // Saturday (today highlight)
                    final isTouched = i == _touchedIndex;
                    return BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: sales[i],
                          width: 28,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                          color: isTouched
                              ? ColorConstants.kPrimaryColor
                              : isToday
                                  ? ColorConstants.kPrimaryColor
                                  : const Color(0xffd0deff),
                          gradient: (isToday || isTouched)
                              ? LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    ColorConstants.kPrimaryColor,
                                    ColorConstants.kPrimaryColor2,
                                  ],
                                )
                              : null,
                        ),
                      ],
                    );
                  }),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _PeriodChip extends StatelessWidget {
  const _PeriodChip({required this.label, this.selected = false});
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: selected ? ColorConstants.kPrimaryColor : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Gilroy',
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : const Color(0xff8892b0),
        ),
      ),
    );
  }
}
