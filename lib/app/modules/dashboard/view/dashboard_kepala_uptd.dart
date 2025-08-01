import 'package:aplikasi_pemrosesan_data_sampah/app/modules/dashboard/controller/dashboard_controller.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/dashboard/view/widget/tps_type.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../styles/app_colors.dart';
import '../../../utils/animate.dart';
// import '../controller/laporan_pembersihan.dart';
import '../controller/jenis_tps_controller.dart';
import '../controller/tps_controller.dart';

class DashboardUPTDPage extends GetView<DashboardController> {
  const DashboardUPTDPage({super.key});

  @override
  Widget build(BuildContext context) {
    final jenisTpsController = Get.find<JenisTpsController>();
    // final laporanController = Get.find<TpsSearchController>();
    final tpsController = Get.find<TpsController>();
    return RefreshIndicator(
      onRefresh: () async {
        await Future.wait([
          jenisTpsController.fetchJenisTps(),
          tpsController.fetchTps(),
        ]);
      },
      child: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            // spacing: 8,
            children: [
              AnimateUtils.fadeScaleSlide(
                Obx(
                  () => Skeletonizer(
                    enabled: jenisTpsController.isLoading.value,
                    child:
                        jenisTpsController.list.length >= 2
                            ? SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  TpsType(
                                    label: jenisTpsController.list[0].jenisTps,
                                    value: jenisTpsController.list[0].jumlahTps
                                        .toStringAsFixed(0),
                                    icon: Icons.warehouse,
                                  ),
                                  SizedBox(width: 8),
                                  TpsType(
                                    label: jenisTpsController.list[1].jenisTps,
                                    value: jenisTpsController.list[1].jumlahTps
                                        .toStringAsFixed(0),
                                    icon: Icons.inventory_2_rounded,
                                  ),
                                ],
                              ),
                            )
                            : SizedBox.shrink(), // atau bisa pakai placeholder loading widget lain
                  ),
                ),
              ),
              AnimateUtils.fadeScaleSlide(
                Obx(
                  () => Skeletonizer(
                    enabled: tpsController.isLoading.value,
                    child: Card(
                      elevation: 2,
                      color: AppColors.white,
                      shadowColor: AppColors.nonactivate,
                      child: Obx(
                        () => ExpansionTile(
                          key: tpsController.expansionKey.value,
                          title: Text(
                            tpsController.selectedTitle.value,
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          leading: Icon(Icons.corporate_fare_outlined),
                          textColor: AppColors.primary,
                          iconColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.transparent),
                          ),
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: TextFormField(
                                controller: tpsController.searchController,
                                decoration: InputDecoration(
                                  hintText: "Cari",
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: AppColors.nonactivate,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  suffixIcon: Icon(Icons.search_rounded),
                                ),
                              ),
                            ),
                            Obx(() {
                              return SizedBox(
                                height: 240,
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: tpsController.filteredList.length,
                                  itemBuilder: (context, index) {
                                    final item =
                                        tpsController.filteredList[index];
                                    return ListTile(
                                      title: Text(item.nama),
                                      onTap:
                                          () => tpsController.selectTitle(
                                            item.nama,
                                          ),
                                    );
                                  },
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Obx(
                () => ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount:
                      tpsController.selectedTitle.value == "Pilih TPS"
                          ? 0
                          : tpsController.filteredList.length,
                  itemBuilder: (context, index) {
                    return AnimateUtils.fadeScaleSlide(
                      Card(
                        color: AppColors.white,
                        shadowColor: AppColors.nonactivate,
                        elevation: 2,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Obx(
                                () => Text(
                                  tpsController.selectedTitle.value,
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                              Text("07-07-2025 00:00"),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
