import 'package:aplikasi_pemrosesan_data_sampah/app/data/services/api_service.dart';

// import '../services/box_service.dart';

class ChangePasswordRepo {
  final ApiService apiService;

  ChangePasswordRepo(this.apiService);

  Future<void> changePassword(
    String newPassword,
    String confirmPassword,
    String token,
    int id,
  ) async {
    await apiService.putData(
      '/index.php/api/users/$id/password',
      payload: {
        'new_password': newPassword,
        'confirm_password': confirmPassword,
      },
      headers: {'Authorization': 'Bearer $token'},
    );
  }
}
