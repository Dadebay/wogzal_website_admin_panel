import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/dashboard_controller.dart';
import 'package:sanly_sahypa/app/product/constants/color_constants.dart';

class LiveTrainsWidget extends StatelessWidget {
  const LiveTrainsWidget({super.key});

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
                'Janly sefer ýagdaýy',
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff0d1e5e),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xffdcffce),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xff3ead2c),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Janly',
                      style: TextStyle(
                        fontFamily: 'Gilroy',
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff3ead2c),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                '30 sek. ara bilen täzelener',
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 11,
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Obx(() => ListView.separated(
                  itemCount: ctrl.liveTrains.length,
                  separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xffe8ecf4)),
                  itemBuilder: (ctx, i) => _TrainRow(train: ctrl.liveTrains[i]),
                )),
          ),
        ],
      ),
    );
  }
}

class _TrainRow extends StatelessWidget {
  const _TrainRow({required this.train});
  final LiveTrain train;

  Color get _statusColor {
    switch (train.status) {
      case TrainStatus.onTime:
        return const Color(0xff3ead2c);
      case TrainStatus.delayed:
        return const Color(0xffffc107);
      case TrainStatus.cancelled:
        return Colors.red;
    }
  }

  String get _statusText {
    switch (train.status) {
      case TrainStatus.onTime:
        return 'Wagtynda';
      case TrainStatus.delayed:
        return '+' + (train.delayMinutes?.toString() ?? '') + ' min';
      case TrainStatus.cancelled:
        return 'Ýatyryldy';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          // Train ID badge
          Container(
            width: 52,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: ColorConstants.kPrimaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              train.id,
              style: const TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: ColorConstants.kPrimaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: 12),

          // Route
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${train.from} → ${train.to}',
                  style: const TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff0d1e5e),
                  ),
                ),
                const SizedBox(height: 6),
                // Progress bar
                train.status == TrainStatus.cancelled
                    ? const Text(
                        'Sefer ýatyryldy',
                        style: TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 11,
                          color: Colors.red,
                        ),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: train.progress,
                          backgroundColor: const Color(0xffe8ecf4),
                          valueColor: AlwaysStoppedAnimation<Color>(_statusColor),
                          minHeight: 5,
                        ),
                      ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Status
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _statusColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              _statusText,
              style: TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: _statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
