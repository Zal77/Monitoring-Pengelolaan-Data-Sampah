import 'package:aplikasi_pemrosesan_data_sampah/app/data/models/driver_model.dart';
import 'package:flutter/material.dart';

import '../services/api_service.dart';

class FetchDriverRepo {
  final ApiService apiService;

  FetchDriverRepo(this.apiService);

  Future<List<DriverModel>> fetchDriver(String token, int uptdId) async {
    final response = await apiService.getData(
      '/index.php/api/driver/$uptdId',
      headers: {'Authorization': 'Bearer $token'},
    );
    debugPrint("Driver response: $response");
    if (response['status'] == true && response['data'] != null) {
      final List data = response['data'];
      return data
          .map((e) => DriverModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } else {
      final message =
          response['error'] ?? response['message'] ?? 'gagal mengambil data';
      throw Exception(message);
    }
  }
}
