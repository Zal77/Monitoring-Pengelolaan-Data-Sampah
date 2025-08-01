import 'package:aplikasi_pemrosesan_data_sampah/app/data/models/jenis_tps_model.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/data/services/api_service.dart';

class FetchJenisTpsRepo {
  final ApiService apiService;

  FetchJenisTpsRepo(this.apiService);

  Future<List<JenisTpsModel>> fetchTps(String token) async {
    final response = await apiService.getData(
      '/index.php/api/tps/jenis_tps',
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response['status'] == true && response['data'] != null) {
      final List data = response['data'];
      return data
          .map((e) => JenisTpsModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } else {
      final message =
          response['error'] ?? response['message'] ?? 'gagal mengambil data';
      throw Exception(message);
    }
  }
}
