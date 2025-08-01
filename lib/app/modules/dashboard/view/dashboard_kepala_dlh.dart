import 'package:aplikasi_pemrosesan_data_sampah/app/modules/dashboard/controller/dashboard_controller.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/dashboard/view/widget/chart_monitoring.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/dashboard/view/widget/tps_type.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../styles/app_colors.dart';
import '../../../utils/animate.dart';
import '../controller/chart_controller.dart';
import '../controller/jenis_tps_controller.dart';

class DashboardDLHPage extends GetView<DashboardController> {
  const DashboardDLHPage({super.key});

  @override
  Widget build(BuildContext context) {
    final chartController = Get.find<ChartController>();
    final jenisTpsController = Get.find<JenisTpsController>();
    return RefreshIndicator(
      onRefresh: () async {
        await Future.wait([jenisTpsController.fetchJenisTps()]);
      },
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            spacing: 8,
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
                                    label: "Landasan Beratap",
                                    value: jenisTpsController.list[0].jumlahTps
                                        .toStringAsFixed(0),
                                    icon: Icons.warehouse,
                                  ),
                                  SizedBox(width: 8),
                                  TpsType(
                                    label: "Landasan Kontainer",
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
                ChartMonitoring(
                  headerText: 'TPA Pecuk',
                  timePeriods: chartController.timePeriods,
                  value: Obx(
                    () => Text(
                      "${chartController.kapasitas.value}",
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(color: AppColors.primary),
                    ),
                  ),
                ),
              ),
              AnimateUtils.fadeScaleSlide(
                ChartMonitoring(
                  headerText: 'TPA Kertawinangun',
                  timePeriods: chartController.timePeriods,
                  value: Obx(
                    () => Text(
                      "${chartController.kapasitas.value}",
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(color: AppColors.primary),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
