import '../models/uptd_model.dart';
import '../services/api_service.dart';

class FetchUptdRepo {
  final ApiService apiService;

  FetchUptdRepo(this.apiService);

  Future<List<UptdModel>> fetchUptd(String token) async {
    final response = await apiService.getData(
      '/index.php/api/uptd',
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response['status'] == true && response['data'] != null) {
      final List data = response['data'];
      return data
          .map((e) => UptdModel.fromMap(e as Map<String, dynamic>))
          .toList();
    } else {
      final message =
          response['error'] ?? response['message'] ?? 'gagal mengambil data';
      throw Exception(message);
    }
  }
}
