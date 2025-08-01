import 'package:aplikasi_pemrosesan_data_sampah/app/data/models/vehicle_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repositories/fetch_vehicle.dart';
import '../../../data/services/box_service.dart';

class DataVehicleController extends GetxController {
  final FetchVehicleRepo vehicleRepo = Get.find<FetchVehicleRepo>();
  final BoxService box = Get.find<BoxService>();
  final RxList<VehicleModel> listVehicle = <VehicleModel>[].obs;
  var isLoading = false.obs;

  late int id;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as int;
    id = args;
    fetchDataVehicle();
  }

  Future<void> fetchDataVehicle() async {
    try {
      isLoading(true);
      debugPrint("Fetching vehicle data for UPTD ID: $id");
      final dataList = await vehicleRepo.fetchVehicle(box.read('token'), id);
      listVehicle.assignAll(dataList);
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
