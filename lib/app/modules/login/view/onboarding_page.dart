import 'package:aplikasi_pemrosesan_data_sampah/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Image_background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 70),
          child: Wrap(
            verticalDirection: VerticalDirection.down,
            runAlignment: WrapAlignment.end,
            runSpacing: 114,
            children: [
              Text(
                "SAMPAH TERKELOLA, BUMI TERJAGA",
                style: GoogleFonts.roboto(
                  fontSize: 54,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.2,
                ),
              ).animate().fadeIn(duration: 1200.ms, delay: 200.ms, begin: 0.4),
              ElevatedButton(
                onPressed: () => Get.toNamed(AppRoutes.login),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  iconColor: Colors.white,
                  iconSize: 24,
                  elevation: 0,
                  minimumSize: Size(double.infinity, 50),
                  side: BorderSide(color: Color(0xFFFFF2AF), width: 2),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Get Started Today",
                      style: GoogleFonts.montserrat(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Icon(Icons.arrow_forward_sharp),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
