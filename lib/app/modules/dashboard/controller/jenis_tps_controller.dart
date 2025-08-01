import 'package:get/get.dart';

import '../../../data/models/jenis_tps_model.dart';
import '../../../data/repositories/fetch_jenis_tps.dart';
import '../../../data/services/box_service.dart';

class JenisTpsController extends GetxController {
  final box = Get.find<BoxService>();
  final FetchJenisTpsRepo tpsRepo = Get.find<FetchJenisTpsRepo>();
  final RxList<JenisTpsModel> list = <JenisTpsModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchJenisTps();
  }

  Future<void> fetchJenisTps() async {
    try {
      isLoading(true);
      final dataList = await tpsRepo.fetchTps(box.read('token'));
      list.assignAll(dataList);
    } catch (e) {
      String errorMessage = e.toString().replaceAll(
        RegExp(r'^[A-Za-z]*Exception: '),
        '',
      );
      if (errorMessage.isEmpty || errorMessage == 'Exception') {
        errorMessage = 'Terjadi kesalahan';
      }
      errorMessage;
    } finally {
      isLoading.value = false;
    }
  }
}
