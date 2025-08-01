import 'package:get/get.dart';
import '../services/api_service.dart';
import '../services/box_service.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ApiService(), permanent: true);
    Get.put(BoxService(), permanent: true);
  }
}
