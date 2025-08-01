import 'package:aplikasi_pemrosesan_data_sampah/app/data/models/login_model.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/data/services/api_service.dart';
import 'package:flutter/material.dart';

class AuthRepository {
  final ApiService apiService;

  AuthRepository(this.apiService);

  Future<LoginModel?> login(String username, String password) async {
    try {
      final response = await apiService.postData(
        '/api/login',
        payload: {'username': username, 'password': password},
      );
      debugPrint("Login response: $response");
      if (response['status'] == true && response['data'] != null) {
        return LoginModel.fromMap(response['data']);
      } else {
        final message =
            response['error'] ?? response['message'] ?? 'Login gagal';
        throw Exception(message);
      }
    } catch (e) {
      rethrow;
    }
  }
}
