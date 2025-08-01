import 'package:aplikasi_pemrosesan_data_sampah/app/data/models/vehicle_model.dart';
import 'package:flutter/rendering.dart';

import '../services/api_service.dart';

class FetchVehicleRepo {
  final ApiService apiService;

  FetchVehicleRepo(this.apiService);

  Future<List<VehicleModel>> fetchVehicle(String token, int uptdId) async {
    final response = await apiService.getData(
      '/index.php/api/vehicle/$uptdId',
      headers: {'Authorization': 'Bearer $token'},
    );
    debugPrint("Vehicle response: $response");
    if (response['status'] == true && response['data'] != null) {
      final List data = response['data'];
      return data
          .map((e) => VehicleModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } else {
      final message =
          response['error'] ?? response['message'] ?? 'gagal mengambil data';
      throw Exception(message);
    }
  }
}
