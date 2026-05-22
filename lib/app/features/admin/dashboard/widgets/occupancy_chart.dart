import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/dashboard_controller.dart';

class OccupancyChart extends StatefulWidget {
  const OccupancyChart({super.key});

  @override
  State<OccupancyChart> createState() => _OccupancyChartState();
}

class _OccupancyChartState extends State<OccupancyChart> {
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<DashboardController>();
    final data = ctrl.occupancyData;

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
          const Text(
            'Dolulyk derejesi',
            style: TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xff0d1e5e),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              children: [
                // Donut chart
                Expanded(
                  flex: 3,
                  child: PieChart(
                    PieChartData(
                      pieTouchData: PieTouchData(
                        touchCallback: (event, pieTouchResponse) {
                          setState(() {
                            if (!event.isInterestedForInteractions || pieTouchResponse == null || pieTouchResponse.touchedSection == null) {
                              _touchedIndex = -1;
                              return;
                            }
                            _touchedIndex = pieTouchResponse.touchedSection!.touchedSectionIndex;
                          });
                        },
                      ),
                      centerSpaceRadius: 48,
                      sectionsSpace: 3,
                      sections: List.generate(data.length, (i) {
                        final item = data[i];
                        final isTouched = i == _touchedIndex;
                        return PieChartSectionData(
                          color: Color(item['color'] as int),
                          value: item['value'] as double,
                          radius: isTouched ? 52 : 44,
                          showTitle: false,
                        );
                      }),
                    ),
                  ),
                ),

                // Legend
                Expanded(
                  flex: 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(data.length, (i) {
                      final item = data[i];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: Color(item['color'] as int),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              item['label'] as String,
                              style: const TextStyle(
                                fontFamily: 'Gilroy',
                                fontSize: 12,
                                color: Color(0xff8892b0),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '%${(item['value'] as double).toInt()}',
                              style: const TextStyle(
                                fontFamily: 'Gilroy',
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xff0d1e5e),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          // Average
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xfff0f4ff),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.circle, size: 10, color: Color(0xff1946bb)),
                SizedBox(width: 8),
                Text(
                  'Ortalama doluluk: %73',
                  style: TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff0d1e5e),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
