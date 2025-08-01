import 'package:aplikasi_pemrosesan_data_sampah/app/styles/app_colors.dart';
import 'package:flutter/material.dart';

class AppShadow {
  static const List<BoxShadow> darkShadow40 = [
    BoxShadow(
      color: AppColors.nonactivate, // 🔥 Tambahkan opacity agar lebih smooth
      blurRadius: 5,
      spreadRadius: 2,
      offset: Offset(0, 3),
    ),
  ];
}
