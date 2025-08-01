import 'dart:async';
import 'dart:math';

import 'package:get/get.dart';

import '../../../data/models/jenis_tps_model.dart';
import '../../../data/repositories/fetch_jenis_tps.dart';
import '../../../data/services/box_service.dart';

class DashboardController extends GetxController {
  final box = Get.find<BoxService>();
  final FetchJenisTpsRepo tpsRepo = Get.find<FetchJenisTpsRepo>();
  final RxList<JenisTpsModel> list = <JenisTpsModel>[].obs;
  var kapasitas = 0.obs;
  final List<String> timePeriods = ["Day", "Week", "Month", "Year"];
  var selectedPeriod = 0.obs;
  Timer? _timer;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchJenisTps();
    _startUpdatingKapasitas();
  }

  Future<void> onRefresh() async {
    try {
      await fetchJenisTps();
      _startUpdatingKapasitas();
    } catch (e) {
      String errorMessage = e.toString().replaceAll(
        RegExp(r'^[A-Za-z]*Exception: '),
        '',
      );
      if (errorMessage.isEmpty || errorMessage == 'Exception') {
        errorMessage = 'Terjadi kesalahan';
      }
      errorMessage;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchJenisTps() async {
    try {
      isLoading(true);
      final dataList = await tpsRepo.fetchTps(box.read('token'));
      list.assignAll(dataList);
    } catch (e) {
      String errorMessage = e.toString().replaceAll(
        RegExp(r'^[A-Za-z]*Exception: '),
        '',
      );
      if (errorMessage.isEmpty || errorMessage == 'Exception') {
        errorMessage = 'Terjadi kesalahan';
      }
      errorMessage;
    } finally {
      isLoading.value = false;
    }
  }

  void onChange(int index) {
    selectedPeriod.value = index;
  }

  String get selectedPeriodvalue => timePeriods[selectedPeriod.value];

  void _startUpdatingKapasitas() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      kapasitas.value = Random().nextInt(100);
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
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
