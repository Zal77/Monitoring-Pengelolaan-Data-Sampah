import 'package:aplikasi_pemrosesan_data_sampah/app/modules/data_uptd/controller/data_uptd_controller.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/routes/app_routes.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/styles/app_colors.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/utils/animate.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skeletonizer/skeletonizer.dart';

class DataOperasionalUptdPage extends GetView<DataUptdController> {
  const DataOperasionalUptdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              SizedBox(
                height: 50,
                child: ListView.builder(
                  controller: controller.scrollController,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.items.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.all(4),
                      child: Obx(() {
                        final isSelected =
                            controller.currentIndex.value == index;
                        return ElevatedButton(
                          onPressed: () {
                            controller.changeIndex(index);
                          },
                          style: ElevatedButton.styleFrom(
                            elevation: isSelected ? 1 : 0,
                            backgroundColor:
                                isSelected
                                    ? Color(0xFFFFF2AF)
                                    : Colors.transparent,
                            foregroundColor: Color(0xFF000000),
                            textStyle: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                            side: BorderSide(
                              color:
                                  isSelected
                                      ? Colors.transparent
                                      : Color(0xFF000000),
                              width: 1,
                            ),
                          ),
                          child: Text(controller.items[index]),
                        );
                      }),
                    );
                  },
                ),
              ),
              TextFormField(
                decoration: InputDecoration(
                  hintText: "Cari",
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.nonactivate),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  suffixIcon: Icon(Icons.search_rounded),
                ),
              ),
              Obx(
                () =>
                    controller.currentIndex.value == 0
                        ? AnimateUtils.fadeScaleSlide(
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: 100,
                                          height: 100,
                                          decoration: BoxDecoration(
                                            color: AppColors.primary,
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.person_outline_rounded,
                                            size: 50,
                                            color: AppColors.white,
                                          ),
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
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
                        )
                        : controller.currentIndex.value == 1
                        ? AnimateUtils.fadeScaleSlide(
                          Skeletonizer(
                            enabled: controller.isLoading.value,
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: controller.listVehicle.length,
                              itemBuilder: (context, index) {
                                final kendaraan = controller.listVehicle[index];
                                return Card(
                                  color: AppColors.white,
                                  shadowColor: AppColors.nonactivate,
                                  elevation: 2,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 8,
                                  ),
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      spacing: 12,
                                      children: [
                                        Container(
                                          width: 100,
                                          height: 100,
                                          decoration: BoxDecoration(
                                            color: AppColors.nonactivate,
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons
                                                .directions_car_filled_outlined,
                                            size: 50,
                                            color: AppColors.white,
                                          ),
                                        ),

                                        Expanded(
                                          child: Column(
                                            spacing: 12,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                kendaraan.namaDriver.isEmpty
                                                    ? "Driver tidak ada"
                                                    : kendaraan.namaDriver,
                                                style:
                                                    Theme.of(
                                                      context,
                                                    ).textTheme.bodyLarge,
                                              ),
                                              Row(
                                                spacing: 4,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        "Jenis",
                                                        style:
                                                            Theme.of(context)
                                                                .textTheme
                                                                .bodyMedium,
                                                      ),
                                                      Text(
                                                        "No Kendaraan",
                                                        style:
                                                            Theme.of(context)
                                                                .textTheme
                                                                .bodyMedium,
                                                      ),
                                                      Text(
                                                        "Max Angkut",
                                                        style:
                                                            Theme.of(context)
                                                                .textTheme
                                                                .bodyMedium,
                                                      ),
                                                    ],
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          ": ${kendaraan.jenisKendaraan}",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyMedium,
                                                        ),
                                                        Text(
                                                          ": ${kendaraan.noPolisi}",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyMedium,
                                                        ),
                                                        Text(
                                                          ": ${kendaraan.kapasitasAngkut}",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyMedium,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        )
                        : controller.currentIndex.value == 2
                        ? AnimateUtils.fadeScaleSlide(
                          Skeletonizer(
                            enabled: controller.isLoading.value,
                            child: Card(
                              color: AppColors.white,
                              shadowColor: AppColors.nonactivate,
                              elevation: 2,
                              child: InkWell(
                                onTap:
                                    () => Get.toNamed(
                                      AppRoutes.riwayatPembelianBBM,
                                    ),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Fauzi",
                                        style: TextStyle(fontSize: 16),
                                      ),
                                      Text(
                                        "07-07-2025 00:00",
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w100,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            // ListView.builder(
                            //   shrinkWrap: true,
                            //   physics: NeverScrollableScrollPhysics(),
                            //   itemCount: controller.listVehicle.length,
                            //   itemBuilder: (context, index) {
                            //     final kendaraan = controller.listVehicle[index];
                            //     return Card(
                            //       color: AppColors.white,
                            //       shadowColor: AppColors.nonactivate,
                            //       elevation: 2,
                            //       margin: const EdgeInsets.symmetric(
                            //         vertical: 8,
                            //       ),
                            //       child: Container(
                            //         width: double.infinity,
                            //         padding: const EdgeInsets.all(12),
                            //         child: Row(
                            //           crossAxisAlignment:
                            //               CrossAxisAlignment.start,
                            //           children: [
                            //             Container(
                            //               width: 100,
                            //               height: 100,
                            //               decoration: BoxDecoration(
                            //                 color: AppColors.primary,
                            //                 borderRadius: BorderRadius.circular(
                            //                   12,
                            //                 ),
                            //               ),
                            //               child: Icon(
                            //                 Icons
                            //                     .directions_car_filled_outlined,
                            //                 size: 50,
                            //                 color: AppColors.white,
                            //               ),
                            //             ),
                            //             SizedBox(width: 12),
                            //             Expanded(
                            //               child: Column(
                            //                 crossAxisAlignment:
                            //                     CrossAxisAlignment.start,
                            //                 children: [
                            //                   Text(
                            //                     kendaraan.namaDriver.isEmpty
                            //                         ? "Driver tidak ada"
                            //                         : kendaraan.namaDriver,
                            //                     style: TextStyle(
                            //                       fontSize: 18,
                            //                       fontWeight: FontWeight.bold,
                            //                     ),
                            //                   ),

                            //                   SizedBox(height: 8),
                            //                   Text(
                            //                     "Jenis: ${kendaraan.jenisKendaraan}",
                            //                     style: TextStyle(fontSize: 14),
                            //                   ),
                            //                   Text(
                            //                     "No Kendaraan: ${kendaraan.noPolisi}",
                            //                     style: TextStyle(fontSize: 14),
                            //                   ),
                            //                 ],
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //     );
                            //   },
                            // ),
                          ),
                        )
                        : AnimateUtils.fadeScaleSlide(
                          Skeletonizer(
                            enabled: controller.isLoading.value,
                            child: Card(
                              color: AppColors.white,
                              shadowColor: AppColors.nonactivate,
                              elevation: 2,
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Rizal Fauzi",
                                      style: TextStyle(fontSize: 16),
                                    ),
                                    Text(
                                      "07-07-2025 00:00",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w100,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // ListView.builder(
                            //   shrinkWrap: true,
                            //   physics: NeverScrollableScrollPhysics(),
                            //   itemCount: controller.listVehicle.length,
                            //   itemBuilder: (context, index) {
                            //     final kendaraan = controller.listVehicle[index];
                            //     return Card(
                            //       color: AppColors.white,
                            //       shadowColor: AppColors.nonactivate,
                            //       elevation: 2,
                            //       margin: const EdgeInsets.symmetric(
                            //         vertical: 8,
                            //       ),
                            //       child: Container(
                            //         width: double.infinity,
                            //         padding: const EdgeInsets.all(12),
                            //         child: Row(
                            //           crossAxisAlignment:
                            //               CrossAxisAlignment.start,
                            //           children: [
                            //             Container(
                            //               width: 100,
                            //               height: 100,
                            //               decoration: BoxDecoration(
                            //                 color: AppColors.primary,
                            //                 borderRadius: BorderRadius.circular(
                            //                   12,
                            //                 ),
                            //               ),
                            //               child: Icon(
                            //                 Icons
                            //                     .directions_car_filled_outlined,
                            //                 size: 50,
                            //                 color: AppColors.white,
                            //               ),
                            //             ),
                            //             SizedBox(width: 12),
                            //             Expanded(
                            //               child: Column(
                            //                 crossAxisAlignment:
                            //                     CrossAxisAlignment.start,
                            //                 children: [
                            //                   Text(
                            //                     kendaraan.namaDriver.isEmpty
                            //                         ? "Driver tidak ada"
                            //                         : kendaraan.namaDriver,
                            //                     style: TextStyle(
                            //                       fontSize: 18,
                            //                       fontWeight: FontWeight.bold,
                            //                     ),
                            //                   ),

                            //                   SizedBox(height: 8),
                            //                   Text(
                            //                     "Jenis: ${kendaraan.jenisKendaraan}",
                            //                     style: TextStyle(fontSize: 14),
                            //                   ),
                            //                   Text(
                            //                     "No Kendaraan: ${kendaraan.noPolisi}",
                            //                     style: TextStyle(fontSize: 14),
                            //                   ),
                            //                 ],
                            //               ),
                            //             ),
                            //           ],
                            //         ),
                            //       ),
                            //     );
                            //   },
                            // ),
                          ),
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
