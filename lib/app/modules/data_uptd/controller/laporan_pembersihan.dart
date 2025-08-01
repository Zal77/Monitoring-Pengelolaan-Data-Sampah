// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class TpsSearchController extends GetxController {
//   final searchText = ''.obs;
//   final searchController = TextEditingController();
//   final RxList<String> originalList =
//       <String>[
//         "TPS Balongan",
//         "TPS Pesisir",
//         "TPS Tegalurung",
//         "TPS Jatibarang",
//         "TPS Indramayu",
//       ].obs;

//   final RxList<String> filteredList = <String>[].obs;

//   get selectedTitle => null;

//   @override
//   void onInit() {
//     super.onInit();
//     filteredList.assignAll(originalList);
//     searchController.addListener(() {
//       searchText.value = searchController.text;
//       filterList();
//     });
//   }

//   void filterList() {
//     final query = searchText.value.toLowerCase();
//     if (query.isEmpty) {
//       filteredList.assignAll(originalList);
//     } else {
//       filteredList.assignAll(
//         originalList.where((item) => item.toLowerCase().contains(query)),
//       );
//     }
//   }

//   @override
//   void onClose() {
//     searchController.dispose();
//     super.onClose();
//   }
// }
