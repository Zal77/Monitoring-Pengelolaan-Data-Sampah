import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TpsSearchController extends GetxController {
  final searchText = ''.obs;
  final searchController = TextEditingController();
  final isExpanded = false.obs;
  final selectedTitle = "Pilih TPS".obs;
  final RxList<String> originalList =
      <String>[
        "TPS Balongan",
        "TPS Pesisir",
        "TPS Tegalurung",
        "TPS Jatibarang",
        "TPS Indramayu",
      ].obs;

  final RxList<String> filteredList = <String>[].obs;
  final expansionKey = Rx<UniqueKey>(UniqueKey());
  @override
  void onInit() {
    super.onInit();
    filteredList.assignAll(originalList);
    searchController.addListener(() {
      searchText.value = searchController.text;
      filterList();
    });
  }

  void filterList() {
    final query = searchText.value.toLowerCase();
    if (query.isEmpty) {
      filteredList.assignAll(originalList);
    } else {
      filteredList.assignAll(
        originalList.where((item) => item.toLowerCase().contains(query)),
      );
    }
  }

  void selectTitle(String value) {
    selectedTitle.value = value;
    expansionKey.value = UniqueKey(); // Reset key to rebuild
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
