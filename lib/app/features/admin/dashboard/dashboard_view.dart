import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/dashboard_controller.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/widgets/live_trains.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/widgets/metric_card.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/widgets/occupancy_chart.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/widgets/sales_chart.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/widgets/system_alerts.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  static const _metricIcons = [
    Icons.confirmation_number_rounded,
    Icons.train_rounded,
    Icons.payments_rounded,
    Icons.people_rounded,
  ];

  static const _metricColors = [
    Color(0xff1946bb),
    Color(0xffE65100),
    Color(0xff00875a),
    Color(0xff7b2cbf),
  ];

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(DashboardController());

    return Obx(() {
      if (ctrl.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: Color(0xff1946bb)),
        );
      }

      return SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Metric cards
            SizedBox(
              height: 90,
              child: Row(
                children: List.generate(
                    ctrl.metrics.length,
                    (i) => Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(right: i < ctrl.metrics.length - 1 ? 16 : 0),
                            child: MetricCard(
                              data: ctrl.metrics[i],
                              icon: _metricIcons[i],
                              accentColor: _metricColors[i],
                            ),
                          ),
                        )),
              ),
            ),

            const SizedBox(height: 20),

            // Charts
            SizedBox(
              height: 270,
              child: SalesChartWidget(),
            ),

            const SizedBox(height: 20),

            // Live trains + alerts
            SizedBox(
              height: 290,
              child: const Row(
                children: [
                  Expanded(flex: 3, child: LiveTrainsWidget()),
                  SizedBox(width: 20),
                  Expanded(flex: 2, child: SystemAlertsWidget()),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      );
    });
  }
}
