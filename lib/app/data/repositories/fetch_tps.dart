import 'package:aplikasi_pemrosesan_data_sampah/app/data/services/api_service.dart';
import 'package:flutter/material.dart';
import '../models/tps_model.dart';

class FetchTpsRepo {
  final ApiService apiService;

  FetchTpsRepo(this.apiService);

  Future<List<TpsModel>> fetchTps(String token) async {
    final response = await apiService.getData(
      '/index.php/api/tps',
      headers: {'Authorization': 'Bearer $token'},
    );
    debugPrint('FetchTpsRepo response: $response');
    if (response['status'] == true && response['data'] != null) {
      final List data = response['data'];
      return data
          .map((e) => TpsModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } else {
      final message =
          response['error'] ?? response['message'] ?? 'gagal mengambil data';
      throw Exception(message);
    }
  }
}
