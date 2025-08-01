import 'package:aplikasi_pemrosesan_data_sampah/app/data/services/box_service.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/navbar_controller.dart';
import 'widget/custom_shape.dart';

class Navbar extends GetView<NavigationController> {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Get.find<BoxService>();
    return Obx(
      () => Scaffold(
        backgroundColor: AppColors.light,
        appBar: AppBar(
          title: Text(
            controller.appbarPageByRole(box.read('role_id'))[controller
                .currentIndex
                .value],
            style: Theme.of(
              context,
            ).textTheme.headlineLarge?.copyWith(color: AppColors.primary),
          ),
          backgroundColor: AppColors.light,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
          toolbarHeight: 70,
          elevation: 0,
        ),
        body: controller.widgetPages()[controller.currentIndex.value],
        bottomNavigationBar: ClipPath(
          clipper: CustomShape(),
          child: Container(
            margin: EdgeInsets.only(top: 16),
            height: 110,
            color: AppColors.primary,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                BottomNavigationBar(
                  selectedItemColor: AppColors.white,
                  unselectedItemColor: AppColors.white,
                  selectedIconTheme: IconThemeData(size: 34),
                  unselectedIconTheme: IconThemeData(size: 28),
                  showUnselectedLabels: false,
                  elevation: 0,
                  backgroundColor: AppColors.primary,
                  items: controller.navItemsByRole(box.read('role_id')),
                  currentIndex: controller.currentIndex.value,
                  onTap: controller.changePage,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
