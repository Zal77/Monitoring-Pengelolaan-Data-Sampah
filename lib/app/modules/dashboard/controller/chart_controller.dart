import 'dart:async';
import 'dart:math';
import 'package:get/get.dart';

class ChartController extends GetxController {
  var kapasitas = 0.obs;
  final List<String> timePeriods = ["Day", "Week", "Month", "Year"];
  var selectedPeriod = 0.obs;
  Timer? _timer;

  void onChange(int index) {
    selectedPeriod.value = index;
  }

  String get selectedPeriodvalue => timePeriods[selectedPeriod.value];

  @override
  void onInit() {
    super.onInit();
    _startUpdatingKapasitas();
  }

  void _startUpdatingKapasitas() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      kapasitas.value = Random().nextInt(100);
    });
  }

  @override
  void onClose() {
    _timer?.cancel(); // Hentikan timer saat controller dihancurkan
    super.onClose();
  }
}

class DataMonitoring {
  DataMonitoring(this.year, this.percent);
  String year;
  double percent;
}

class Data {
  final DateTime date;
  final double percent;

  Data(this.date, this.percent);
}
