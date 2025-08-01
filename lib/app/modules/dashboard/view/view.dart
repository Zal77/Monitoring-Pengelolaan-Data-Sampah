import 'package:aplikasi_pemrosesan_data_sampah/app/data/services/box_service.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/dashboard/view/dashboard_kepala_dlh.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/dashboard/view/dashboard_kepala_uptd.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardPage extends GetView<BoxService> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          controller.box.read('role_id') == 8
              ? DashboardDLHPage()
              : controller.box.read('role_id') == 6
              ? DashboardUPTDPage()
              : const SizedBox(),
    );
  }
}
