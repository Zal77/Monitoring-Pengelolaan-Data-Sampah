import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../dashboard/view/view.dart';
import '../../data_uptd/view/view.dart';
import '../../profile/view/view.dart';

class NavigationController extends GetxController {
  var currentIndex = 0.obs;

  List<String> appbarPageByRole(int role) {
    if (role == 8 || role == 6) {
      return ["MONITORING", "Data UPTD", "PROFILE"];
    } else {
      return [];
    }
  }

  List<Widget> widgetPages() {
    return [
      const DashboardPage(),
      const DataUptdPage(), // Data UPTD
      const ProfilePage(),
    ];
  }

  List<BottomNavigationBarItem> navItemsByRole(int role) {
    if (role == 8) {
      return const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          label: "Dashboard",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.corporate_fare_rounded),
          label: "Data UPTD",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline_rounded),
          label: "Profile",
        ),
      ];
    } else if (role == 6) {
      return const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          label: "Dashboard",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.analytics_outlined),
          label: "Data UPTD",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline_rounded),
          label: "Profile",
        ),
      ];
    }
    return <BottomNavigationBarItem>[];
  }

  void changePage(int index) {
    currentIndex.value = index;
  }
}
