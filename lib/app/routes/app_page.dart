import 'package:aplikasi_pemrosesan_data_sampah/app/data/binding/app_binding.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/data/binding/repo_binding.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/dashboard/binding/binding.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/binding/binding.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/view/data_pembelian_bbm.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/view/data_vehicle.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/view/data_driver.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/profile/binding/binding.dart';

import '../modules/data_uptd/view/data_pembersihan.dart';
import '../modules/login/binding/binding.dart';
import '../modules/login/view/forgot_password_page.dart';
import '../modules/login/view/onboarding_page.dart';
import '../modules/login/view/view.dart';
import '../modules/navigation/view/view.dart';
import '../modules/navigation/binding/binding.dart';
import 'package:get/get.dart';
import '../modules/profile/view/change_password_page.dart';
import 'app_routes.dart';

class AppPage {
  static final routes = [
    GetPage(
      name: AppRoutes.navigation,
      page: () => const Navbar(),
      binding: BindingsBuilder(() {
        NavigationBinding().dependencies();
        DashboardBinding().dependencies();
        UptdBinding().dependencies();
        RepoBinding().dependencies();
      }),
      transition: Transition.fadeIn,
      transitionDuration: Duration(milliseconds: 600),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
      binding: BindingsBuilder(() {
        LoginBinding().dependencies();
        RepoBinding().dependencies();
        AppBinding().dependencies();
      }),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => OnBoardingPage(),
      transition: Transition.fadeIn,
      transitionDuration: Duration(milliseconds: 600),
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => ForgotPasswordPage(),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
    ),
    GetPage(
      name: AppRoutes.changePassword,
      page: () => ChangePasswordPage(),
      binding: BindingsBuilder(() {
        ProfileBinding().dependencies();
        RepoBinding().dependencies();
      }),
      transition: Transition.rightToLeft,
      transitionDuration: Duration(milliseconds: 500),
    ),
    GetPage(
      name: AppRoutes.dataDriver,
      page: () => DataDriverPage(),
      binding: UptdBinding(),
    ),
    GetPage(
      name: AppRoutes.dataVehicle,
      page: () => const DataVehiclePage(),
      binding: UptdBinding(),
    ),
    GetPage(
      name: AppRoutes.riwayatPembelianBBM,
      page: () => const RiwayatPembelianBBM(),
      binding: UptdBinding(),
    ),
    GetPage(
      name: AppRoutes.riwayatPembersihanTPS,
      page: () => RiwayatPembersihanTPS(),
      binding: UptdBinding(),
    ),
  ];
}
