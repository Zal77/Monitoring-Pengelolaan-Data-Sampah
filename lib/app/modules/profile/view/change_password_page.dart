import 'package:aplikasi_pemrosesan_data_sampah/app/modules/profile/controller/change_password_controller.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/profile/view/widget/password_requirement.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/profile/view/widget/form.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';

class ChangePasswordPage extends GetView<ChangePasswordController> {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Change Password',
          style: GoogleFonts.montserrat(
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 32),
          onPressed: () {
            Get.back();
          },
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: controller.formKey,
                    child: Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        Obx(
                          () => FormInputPassword(
                            labeltext: "Password Baru",
                            hinttext: "Masukkan password baru",
                            icon: Icons.lock_outline_rounded,
                            controller: controller.newPasswordController,
                            obsecureText: controller.isPasswordHidden.value,
                            onSuffixTap: controller.toggleNewPasswordVisibility,
                            onChange: controller.onPasswordChanged,
                          ),
                        ),

                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: AppColors.nonactivate,
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Obx(
                            () => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Password harus terdiri dari",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.white,
                                  ),
                                ),
                                Row(
                                  children: [
                                    PasswordRequirement(
                                      isValid:
                                          controller.passwordChecks[0].value,
                                      text: "Minimal 8 karakter",
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    PasswordRequirement(
                                      isValid:
                                          controller.passwordChecks[1].value,
                                      text: "Mengandung huruf",
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    PasswordRequirement(
                                      isValid:
                                          controller.passwordChecks[2].value,
                                      text: "Mengandung nomor",
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Obx(
                          () => FormInputPassword(
                            labeltext: "Konfirmasi Password",
                            hinttext: "Masukkan konfirmasi password",
                            icon: Icons.lock_outline_rounded,
                            controller: controller.confirmPasswordController,
                            obsecureText: controller.isPasswordHidden2.value,
                            onSuffixTap:
                                controller.toggleConfirmPasswordVisibility,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: ElevatedButton(
                  onPressed: () => controller.changePassword(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFF2AF),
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
                          "Submit",
                          style: GoogleFonts.montserrat(
                            fontSize: 16,
                            color: AppColors.dark,
                            fontWeight: FontWeight.w600,
                          ),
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
