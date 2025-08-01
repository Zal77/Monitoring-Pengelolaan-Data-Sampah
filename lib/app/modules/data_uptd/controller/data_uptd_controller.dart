import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/driver_model.dart';
import '../../../data/models/vehicle_model.dart';
import '../../../data/repositories/fetch_driver.dart';
import '../../../data/repositories/fetch_vehicle.dart';
import '../../../data/services/box_service.dart';

class DataUptdController extends GetxController {
  var currentIndex = 0.obs;
  final ScrollController scrollController = ScrollController();
  final FetchVehicleRepo vehicleRepo = Get.find<FetchVehicleRepo>();
  final FetchDriverRepo driverRepo = Get.find<FetchDriverRepo>();
  final BoxService box = Get.find<BoxService>();
  final RxList<VehicleModel> listVehicle = <VehicleModel>[].obs;
  final RxList<DriverModel> listDriver = <DriverModel>[].obs;
  var isLoading = false.obs;
  final List<String> items = [
    "Data Supir",
    "Data Kendaraan",
    "Riwayat Pembersihan TPS",
    "Riwayat Pembelian BBM",
  ];

  @override
  void onInit() {
    super.onInit();
    fetchDataDriver(); // Fetch default tab: "Data Supir"
  }

  void scrollToItem(int index) {
    final itemWidth = 100.0;
    final padding = 8.0;
    final targetOffset = index * (itemWidth + padding);
    final maxOffset = scrollController.position.maxScrollExtent;
    final safeOffset = targetOffset.clamp(0.0, maxOffset);
    if ((scrollController.offset - safeOffset).abs() > 1.0) {
      scrollController.animateTo(
        safeOffset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void changeIndex(int index) {
    scrollToItem(index);
    currentIndex.value = index;
    switch (index) {
      case 0:
        fetchDataDriver();
        break;
      case 1:
        fetchDataKendaraan();
        break;
      case 2:
        // Placeholder();
        break;
      case 3:
        // Placeholder();
        break;
      default:
        break;
    }
  }

  Future<void> fetchDataDriver() async {
    try {
      isLoading(true);
      final dataList = await driverRepo.fetchDriver(
        box.read('token'),
        box.read('uptd_id'),
      );
      listDriver.assignAll(dataList);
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

  Future<void> fetchDataKendaraan() async {
    try {
      isLoading(true);
      final dataList = await vehicleRepo.fetchVehicle(
        box.read('token'),
        box.read('uptd_id'),
      );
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
