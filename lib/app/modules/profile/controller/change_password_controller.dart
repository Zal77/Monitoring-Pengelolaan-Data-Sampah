import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repositories/change_password_repo.dart';
import '../../../routes/app_routes.dart';
import '../../../styles/app_colors.dart';

class ChangePasswordController extends GetxController {
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final isPasswordHidden = true.obs;
  final isPasswordHidden2 = true.obs;
  final isLoading = false.obs;
  late int id;
  late String token;
  final ChangePasswordRepo changePasswordRepo = Get.find<ChangePasswordRepo>();

  List<RxBool> passwordChecks = [
    false.obs, // min 8 karakter
    false.obs, // huruf
    false.obs, // angka
  ];

  void onPasswordChanged(String value) {
    passwordChecks[0].value = value.length >= 8;
    passwordChecks[1].value = RegExp(r'[A-Za-z]').hasMatch(value);
    passwordChecks[2].value = RegExp(r'[0-9]').hasMatch(value);
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    id = args['id'];
    token = args['token'];
  }

  Future<void> changePassword() async {
    if (formKey.currentState!.validate()) {
      final allValid = passwordChecks.every((check) => check.value);
      if (!allValid) {
        showErrorSnackbar(
          "Password tidak valid",
          "Password harus memenuhi semua kriteria",
        );
        return;
      }
      try {
        isLoading.value = true;
        final newPassword = newPasswordController.text.trim();
        final confirmPassword = confirmPasswordController.text.trim();
        await changePasswordRepo.changePassword(
          newPassword,
          confirmPassword,
          token,
          id,
        );
        showSuccessSnackbar('Success', 'Password changed successfully');
        Get.offAndToNamed(AppRoutes.navigation);
      } catch (e) {
        String errorMessage;
        errorMessage = e.toString().replaceAll(
          RegExp(r'^[A-Za-z]*Exception: '),
          '',
        );
        if (errorMessage.isEmpty || errorMessage == 'Exception') {
          errorMessage = 'Terjadi kesalahan, coba lagi nanti';
        }
        showErrorSnackbar('Maaf', errorMessage);
      } finally {
        isLoading.value = false;
      }
    }
  }

  void showErrorSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      backgroundColor: AppColors.red,
      colorText: AppColors.white,
      duration: const Duration(seconds: 2),
      snackPosition: SnackPosition.BOTTOM,
      icon: const Icon(Icons.error, color: AppColors.white, size: 40),
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      borderRadius: 12,
    );
  }

  void showSuccessSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      backgroundColor: AppColors.green,
      colorText: AppColors.white,
      duration: const Duration(seconds: 2),
      snackPosition: SnackPosition.TOP,
      icon: const Icon(Icons.check_circle, color: AppColors.white, size: 40),
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
      borderRadius: 12,
    );
  }

  void toggleNewPasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isPasswordHidden2.value = !isPasswordHidden2.value;
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    super.onClose();
  }
}
