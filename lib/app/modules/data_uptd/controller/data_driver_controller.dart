import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../data/models/driver_model.dart';
import '../../../data/repositories/fetch_driver.dart';
import '../../../data/services/box_service.dart';

class DataDriverController extends GetxController {
  final FetchDriverRepo driverRepo = Get.find<FetchDriverRepo>();
  final BoxService box = Get.find<BoxService>();
  final RxList<DriverModel> listDriver = <DriverModel>[].obs;
  var isLoading = false.obs;

  late int id;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as int;
    id = args;
    fetchDataDriver();
  }

  Future<void> fetchDataDriver() async {
    try {
      isLoading(true);
      debugPrint("Fetching driver data for UPTD ID: $id");
      final dataList = await driverRepo.fetchDriver(box.read('token'), id);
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
}
