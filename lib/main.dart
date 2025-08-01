import 'package:aplikasi_pemrosesan_data_sampah/app/data/binding/app_binding.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_page.dart';
import 'app/routes/app_routes.dart';
import 'app/styles/app_colors.dart';

void main() async {
  await GetStorage.init();

  final box = GetStorage();
  final isLoggedIn = box.read('isLoggedIn') ?? false;
  runApp(MainApp(isLoggedIn));
}

class MainApp extends StatelessWidget {
  final bool isLoggedIn;
  const MainApp(this.isLoggedIn, {super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "PEDAS",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.montserratTextTheme().copyWith(
          headlineLarge: GoogleFonts.montserrat(
            fontSize: 32,
            fontWeight: FontWeight.w700, // Bold lebih tebal
            color: AppColors.dark,
          ),
          headlineMedium: GoogleFonts.montserrat(
            fontSize: 28,
            fontWeight: FontWeight.w700, // Bold lebih tebal
            color: Color(0xFF8E3EF0),
          ),
          headlineSmall: GoogleFonts.montserrat(
            fontSize: 24,
            fontWeight: FontWeight.w700, // Bold lebih tebal
            color: Color(0xFF8E3EF0),
          ),
          bodyLarge: GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          bodyMedium: GoogleFonts.montserrat(
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          bodySmall: GoogleFonts.montserrat(
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      themeMode: ThemeMode.system,
      initialBinding: AppBinding(),
      initialRoute: isLoggedIn ? AppRoutes.navigation : AppRoutes.onboarding,
      getPages: AppPage.routes,
    );
  }
}
