import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../styles/app_colors.dart';
import '../../../utils/animate.dart';
import '../controller/data_driver_controller.dart';

class DataDriverPage extends GetView<DataDriverController> {
  const DataDriverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Data Driver"),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        toolbarHeight: 70,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Obx(
            () => AnimateUtils.fadeScaleSlide(
              Skeletonizer(
                enabled: controller.isLoading.value,
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.listDriver.length,
                  itemBuilder: (context, index) {
                    final driver = controller.listDriver[index];
                    return Card(
                      color: AppColors.white,
                      shadowColor: AppColors.nonactivate,
                      elevation: 2,
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(12),
                        child: Row(
                          spacing: 12,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.person_outline_rounded,
                                size: 50,
                                color: AppColors.white,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  driver.nama,
                                  style: TextStyle(fontSize: 18),
                                ),
                                Text(
                                  driver.role,
                                  style: TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
