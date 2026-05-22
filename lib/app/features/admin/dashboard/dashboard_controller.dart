import 'dart:async';
import 'package:get/get.dart';

class MetricData {
  final String label;
  final String value;
  final String subtitle;
  final bool isPositive;
  final String change;

  const MetricData({
    required this.label,
    required this.value,
    required this.subtitle,
    required this.isPositive,
    required this.change,
  });
}

class LiveTrain {
  final String id;
  final String from;
  final String to;
  final TrainStatus status;
  final int? delayMinutes;
  final double progress; // 0.0 - 1.0

  const LiveTrain({
    required this.id,
    required this.from,
    required this.to,
    required this.status,
    this.delayMinutes,
    required this.progress,
  });
}

enum TrainStatus { onTime, delayed, cancelled }

class SystemAlert {
  final SystemAlertLevel level;
  final String message;
  final String time;

  const SystemAlert({
    required this.level,
    required this.message,
    required this.time,
  });
}

enum SystemAlertLevel { critical, warning, info, success }

class DashboardController extends GetxController {
  final metrics = <MetricData>[].obs;
  final liveTrains = <LiveTrain>[].obs;
  final systemAlerts = <SystemAlert>[].obs;
  final weeklySales = <double>[].obs;
  final isLoading = true.obs;
  Timer? _refreshTimer;

  @override
  void onInit() {
    super.onInit();
    _loadData();
    _refreshTimer = Timer.periodic(const Duration(seconds: 30), (_) => _refreshLiveData());
  }

  @override
  void onClose() {
    _refreshTimer?.cancel();
    super.onClose();
  }

  void _loadData() {
    isLoading.value = true;
    Future.delayed(const Duration(milliseconds: 600), () {
      _setMetrics();
      _setWeeklySales();
      _setLiveTrains();
      _setSystemAlerts();
      isLoading.value = false;
    });
  }

  void _setMetrics() {
    metrics.value = const [
      MetricData(
        label: 'Günlük satyş',
        value: '1 247',
        subtitle: '+12% öňki günden',
        isPositive: true,
        change: '+12%',
      ),
      MetricData(
        label: 'Işjeň sefer',
        value: '18',
        subtitle: '3 giüe galan, 1 ýatyryldy',
        isPositive: false,
        change: '3 giüe galan',
      ),
      MetricData(
        label: 'Günlük girdeji',
        value: '84 320',
        subtitle: 'TMT',
        isPositive: true,
        change: '+8%',
      ),
      MetricData(
        label: 'Işjeň ýolagçy',
        value: '3 891',
        subtitle: '-4% hepdelik ort.',
        isPositive: false,
        change: '-4%',
      ),
    ];
  }

  void _setWeeklySales() {
    weeklySales.value = [820, 960, 740, 1100, 980, 1247, 650];
  }

  void _setLiveTrains() {
    liveTrains.value = const [
      LiveTrain(
        id: 'T-012',
        from: 'Aşgabat',
        to: 'Mary',
        status: TrainStatus.onTime,
        progress: 0.45,
      ),
      LiveTrain(
        id: 'T-007',
        from: 'Mary',
        to: 'Türkmenabat',
        status: TrainStatus.delayed,
        delayMinutes: 14,
        progress: 0.7,
      ),
      LiveTrain(
        id: 'T-019',
        from: 'Türkmenabat',
        to: 'Aşgabat',
        status: TrainStatus.onTime,
        progress: 0.2,
      ),
      LiveTrain(
        id: 'T-003',
        from: 'Balkanabat',
        to: 'Aşgabat',
        status: TrainStatus.cancelled,
        progress: 0.0,
      ),
    ];
  }

  void _setSystemAlerts() {
    systemAlerts.value = const [
      SystemAlert(
        level: SystemAlertLevel.critical,
        message: 'T-003 seferi tehniki näsazlyk sebäpli ýatyryldy',
        time: '09:14',
      ),
      SystemAlert(
        level: SystemAlertLevel.warning,
        message: 'T-007 Mary stansiýasynda 14 min giüe galdy',
        time: '10:32',
      ),
      SystemAlert(
        level: SystemAlertLevel.info,
        message: 'Türkmenabat kassa 3 birikimi kesildi',
        time: '11:05',
      ),
      SystemAlert(
        level: SystemAlertLevel.success,
        message: 'Gijeki ätiýaçlama üstünlikli tamamlandy',
        time: '03:00',
      ),
    ];
  }

  void _refreshLiveData() => _setLiveTrains();

  // Occupancy data
  final List<Map<String, dynamic>> occupancyData = const [
    {'label': '1. synp', 'value': 65.0, 'color': 0xff1946bb},
    {'label': '2. synp', 'value': 84.0, 'color': 0xff187bff},
    {'label': 'VIP', 'value': 52.0, 'color': 0xffbf7ef3},
    {'label': 'Boş', 'value': 27.0, 'color': 0xffe8ecf4},
  ];
}
