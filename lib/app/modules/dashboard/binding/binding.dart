import 'package:get/get.dart';

import '../controller/chart_controller.dart';
import '../controller/dashboard_controller.dart';
import '../controller/jenis_tps_controller.dart';
import '../controller/laporan_pembersihan.dart';
import '../controller/tps_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChartController());
    Get.lazyPut(() => JenisTpsController());
    Get.lazyPut(() => TpsController());
    Get.lazyPut(() => DashboardController());
    Get.lazyPut(() => TpsSearchController());
  }
}
