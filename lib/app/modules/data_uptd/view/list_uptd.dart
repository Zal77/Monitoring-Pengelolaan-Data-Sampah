import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/controller/list_uptd_controller.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/view/widget/card_list.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/routes/app_routes.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/utils/animate.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ListUptdPage extends GetView<ListUptdController> {
  const ListUptdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () =>
          controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: RefreshIndicator(
                  onRefresh: controller.onRefresh,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.listUptd.length,
                    itemBuilder: (context, index) {
                      final uptd = controller.listUptd[index];
                      return AnimateUtils.fadeSlideFromLeft(
                        Skeletonizer(
                          enabled: controller.isLoading.value,
                          child: CardList(
                            keyTile: controller.expansionKey.value,
                            label: uptd.namaUptd,
                            dataSupir:
                                () => Get.toNamed(
                                  AppRoutes.dataDriver,
                                  arguments: uptd.idUptd,
                                ),
                            dataKendaraan:
                                () => Get.toNamed(
                                  AppRoutes.dataVehicle,
                                  arguments: uptd.idUptd,
                                ),
                            riwayatPembersihan:
                                () => Get.toNamed(
                                  AppRoutes.riwayatPembersihanTPS,
                                  arguments: uptd.idUptd,
                                ),
                            riwayatPembelianbbm:
                                () => Get.toNamed(
                                  AppRoutes.riwayatPembelianBBM,
                                  arguments: uptd.idUptd,
                                ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
    );
  }
}
