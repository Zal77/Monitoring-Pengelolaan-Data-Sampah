import 'package:get/get.dart';

import '../controller/change_password_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    // Get.lazyPut(() => ProfileController());
    Get.lazyPut(() => ChangePasswordController());
  }
}
