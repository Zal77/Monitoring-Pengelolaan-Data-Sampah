import 'package:aplikasi_pemrosesan_data_sampah/app/theme/app_theme.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ThemeController extends GetxController {
  Rx<ThemeData> themeData = AppTheme.lightTheme.obs;

  void updateTheme(bool isDarkMode) {
    if (isDarkMode) {
      themeData.value = AppTheme.darkTheme;
    } else {
      themeData.value = AppTheme.lightTheme;
    }
    update(); //
  }
}
