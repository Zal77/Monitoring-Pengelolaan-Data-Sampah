import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/repositories/auth_repo.dart';
import '../../../data/services/box_service.dart';
import '../../../routes/app_routes.dart';
import '../../../styles/app_colors.dart';

class LoginController extends GetxController {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();
  final formKey = GlobalKey<FormState>();
  final isPasswordHidden = true.obs;
  final box = Get.find<BoxService>();

  final AuthRepository authRepository = Get.find<AuthRepository>();

  final isLoading = false.obs;

  Future<void> login() async {
    if (formKey.currentState!.validate()) {
      try {
        isLoading.value = true;
        final username = usernameController.text.trim();
        final password = passwordController.text.trim();
        final login = await authRepository.login(username, password);
        debugPrint('Login response: $login');

        if (login != null) {
          final token = login.token;
          final user = login.user;
          box.write('token', token);
          box.write('user_id', user.id);
          box.write('username', user.nama);
          box.write('role_id', user.idRole);
          box.write('role', user.role);
          box.write('uptd_id', user.uptdId);
          box.write('nama_uptd', user.namaUptd);
          box.write('email', user.email);
          box.write('nama', user.username);
          box.write('no_telp', user.noHp);
          box.write('alamat', user.alamatUser);
          box.write('isLoggedIn', true);

          debugPrint('User data: ${user.toMap()}');

          if (user.idRole == 6 || user.idRole == 8) {
            Get.offAllNamed(AppRoutes.navigation);
          } else {
            showErrorSnackbar("Login gagal", "useranaem atau password salah");
          }
        }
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

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }
}
