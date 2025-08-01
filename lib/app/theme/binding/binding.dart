import 'package:get/get.dart';
import '../controller/app_theme_controller.dart';

class ThemeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(() => ThemeController());
  }
}
