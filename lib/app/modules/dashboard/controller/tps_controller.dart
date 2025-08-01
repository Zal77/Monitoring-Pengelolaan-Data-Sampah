import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/tps_model.dart';
import '../../../data/repositories/fetch_tps.dart';
import '../../../data/services/box_service.dart';

class TpsController extends GetxController {
  final box = Get.find<BoxService>();
  final FetchTpsRepo tpsRepo = Get.find<FetchTpsRepo>();

  final RxList<TpsModel> list = <TpsModel>[].obs;
  final RxList<TpsModel> filteredList = <TpsModel>[].obs;

  final isLoading = false.obs;
  final searchText = ''.obs;
  final searchController = TextEditingController();
  final selectedTitle = "Pilih TPS".obs;
  final expansionKey = Rx<UniqueKey>(UniqueKey());

  @override
  void onInit() {
    super.onInit();
    fetchTps();
    searchController.addListener(() {
      searchText.value = searchController.text;
      filterList();
    });
  }

  void filterList() {
    final query = searchText.value.toLowerCase();
    if (query.isEmpty) {
      filteredList.assignAll(list);
    } else {
      filteredList.assignAll(
        list.where((item) => item.nama.toLowerCase().contains(query)),
      );
    }
  }

  void selectTitle(String value) {
    selectedTitle.value = value;
    expansionKey.value = UniqueKey();
  }

  Future<void> fetchTps() async {
    try {
      isLoading(true);
      final dataList = await tpsRepo.fetchTps(box.read('token'));
      list.assignAll(dataList);
      filteredList.assignAll(dataList);
    } catch (e) {
      String errorMessage = e.toString().replaceAll(
        RegExp(r'^[A-Za-z]*Exception: '),
        '',
      );
      debugPrint("Error: $errorMessage");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
