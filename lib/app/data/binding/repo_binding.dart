import 'package:get/get.dart';

import '../repositories/auth_repo.dart';
import '../repositories/change_password_repo.dart';
import '../repositories/fetch_driver.dart';
import '../repositories/fetch_jenis_tps.dart';
import '../repositories/fetch_tps.dart';
import '../repositories/fetch_uptd.dart';
import '../repositories/fetch_vehicle.dart';
import '../services/api_service.dart';

class RepoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthRepository>(() => AuthRepository(Get.find<ApiService>()));
    Get.lazyPut<ChangePasswordRepo>(
      () => ChangePasswordRepo(Get.find<ApiService>()),
    );
    Get.lazyPut<FetchJenisTpsRepo>(
      () => FetchJenisTpsRepo(Get.find<ApiService>()),
    );
    Get.lazyPut<FetchTpsRepo>(() => FetchTpsRepo(Get.find<ApiService>()));
    Get.lazyPut<FetchVehicleRepo>(
      () => FetchVehicleRepo(Get.find<ApiService>()),
    );
    Get.lazyPut<FetchDriverRepo>(() => FetchDriverRepo(Get.find<ApiService>()));
    Get.lazyPut<FetchUptdRepo>(() => FetchUptdRepo(Get.find<ApiService>()));
  }
}
