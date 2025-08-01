import 'package:aplikasi_pemrosesan_data_sampah/app/routes/app_routes.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'widget/custom_shape.dart';
import 'widget/form.dart';
import '../controller/login_controller.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(220),

        child: Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: ClipPath(
            clipper: SemiCircleClipper(),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 50, horizontal: 20),
              color: AppColors.primary,
              child: SizedBox(
                height: 220,
                child: Column(
                  spacing: 8,
                  children: [
                    Text(
                      "PEDAS",
                      style: GoogleFonts.montserrat(
                        color: AppColors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        "Solusi digital monitoring pengelolaan sampah yang lebih efisien",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 32, horizontal: 16),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 32,
                    children: [
                      Column(
                        children: [
                          Text(
                            "Selamat Datang!",
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "Silahkan login untuk melanjutkan",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 8,
                        children: [
                          Form(
                            key: controller.formKey,
                            child: Wrap(
                              verticalDirection: VerticalDirection.down,
                              runSpacing: 24,
                              children: [
                                FormInput(
                                  labeltext: "Username",
                                  hinttext: "Masukkan username",
                                  icon: Icons.person_outline_rounded,
                                  controller: controller.usernameController,
                                  focusNode: controller.emailFocusNode,
                                  nextFocusNode: controller.passwordFocusNode,
                                ),
                                Obx(
                                  () => FormInput(
                                    labeltext: "Password",
                                    hinttext: "Masukkan password",
                                    icon: Icons.lock_outline_rounded,
                                    controller: controller.passwordController,
                                    focusNode: controller.passwordFocusNode,
                                    obsecureText:
                                        controller.isPasswordHidden.value,
                                    onSuffixTap:
                                        controller.togglePasswordVisibility,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            alignment: Alignment.centerRight,
                            child: InkWell(
                              onTap:
                                  () => Get.toNamed(AppRoutes.forgotPassword),
                              child: Padding(
                                padding: EdgeInsets.all(4),
                                child: Text(
                                  "Lupa Password?",
                                  style: Theme.of(context).textTheme.bodyMedium!
                                      .copyWith(color: Colors.blue),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 32),
                child: ElevatedButton(
                  onPressed: () => controller.login(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Obx(() {
                    return controller.isLoading.value
                        ? SizedBox(
                          width: 40,
                          height: 40,
                          child: LoadingIndicator(
                            indicatorType: Indicator.ballPulseSync,
                            colors: [
                              AppColors.primary,
                              AppColors.nonactivate,
                              AppColors.red,
                            ],
                            strokeWidth: 2,
                          ),
                        )
                        : Text(
                          "Login",
                          style: Theme.of(context).textTheme.bodyLarge,
                        );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
