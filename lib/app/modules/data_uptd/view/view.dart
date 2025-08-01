import 'package:aplikasi_pemrosesan_data_sampah/app/data/services/box_service.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/view/data_operasional_uptd.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/view/list_uptd.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DataUptdPage extends GetView<BoxService> {
  const DataUptdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          controller.box.read('role_id') == 8
              ? ListUptdPage()
              : controller.box.read('role_id') == 6
              ? DataOperasionalUptdPage()
              : const SizedBox(),
    );
  }
}
