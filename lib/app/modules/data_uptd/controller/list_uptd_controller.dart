import 'package:aplikasi_pemrosesan_data_sampah/app/data/models/uptd_model.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/data/repositories/fetch_uptd.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/data/services/box_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/driver_model.dart';
import '../../../data/models/vehicle_model.dart';
import '../../../data/repositories/fetch_driver.dart';
import '../../../data/repositories/fetch_vehicle.dart';

class ListUptdController extends GetxController {
  var isLoading = false.obs;

  final FetchVehicleRepo vehicleRepo = Get.find<FetchVehicleRepo>();
  final FetchDriverRepo driverRepo = Get.find<FetchDriverRepo>();
  final BoxService box = Get.find<BoxService>();
  final RxList<VehicleModel> listVehicle = <VehicleModel>[].obs;
  final RxList<DriverModel> listDriver = <DriverModel>[].obs;
  final FetchUptdRepo uptdRepo = Get.find<FetchUptdRepo>();
  final RxList<UptdModel> listUptd = <UptdModel>[].obs;
  final expansionKey = Rx<UniqueKey>(UniqueKey());

  @override
  void onInit() {
    super.onInit();
    fetchUptd();
  }

  Future<void> onRefresh() async {
    try {
      await fetchUptd();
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

  Future<void> fetchUptd() async {
    try {
      isLoading(true);
      final dataList = await uptdRepo.fetchUptd(box.read('token'));
      listUptd.assignAll(dataList);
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
}
