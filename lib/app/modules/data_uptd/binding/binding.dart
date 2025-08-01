import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/controller/list_uptd_controller.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/controller/data_uptd_controller.dart';
import 'package:get/get.dart';

import '../controller/data_driver_controller.dart';
import '../controller/data_vehicle_controller.dart';

class UptdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ListUptdController());
    Get.lazyPut(() => DataUptdController(), fenix: true);
    Get.lazyPut(() => DataVehicleController(), fenix: true);
    Get.lazyPut(() => DataDriverController(), fenix: true);
  }
}
