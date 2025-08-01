import 'package:aplikasi_pemrosesan_data_sampah/app/data/services/box_service.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/modules/profile/view/widget/profile_info.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/routes/app_routes.dart';
import 'package:aplikasi_pemrosesan_data_sampah/app/utils/animate.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../styles/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Get.find<BoxService>();
    return Scaffold(
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            width: double.infinity,
            height: 126,
            child: AnimateUtils.fadeSlideFromLeft(
              Card(
                color: AppColors.white,
                shadowColor: AppColors.nonactivate,
                elevation: 3,

                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: 12,
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: AppColors.primary,
                              child: Icon(
                                Icons.person_outline_rounded,
                                size: 50,
                                color: AppColors.white,
                              ),
                            ),
                            Flexible(
                              child: Column(
                                spacing: 6,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    box.read('username'),
                                    style: GoogleFonts.montserrat(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),

                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        box.read('email'),
                                        style: GoogleFonts.montserrat(
                                          fontSize: 12,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        box.read('role'),
                                        style: GoogleFonts.montserrat(
                                          fontSize: 12,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.edit_note_rounded),
                        iconSize: 28,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 16),
            margin: EdgeInsets.only(top: 120),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  AnimateUtils.fadeScaleSlide(
                    ProfileInfo(
                      icon: Icons.lock_outline_rounded,
                      subtitle: "Ganti Password",
                      showTitle: false,
                      showChevron: true,
                      showdetector: true,
                      onTap:
                          () => Get.toNamed(
                            AppRoutes.changePassword,
                            arguments: {
                              'id': box.read('user_id'),
                              'token': box.read('token'),
                            },
                          ),
                    ),
                  ),
                  AnimateUtils.fadeScaleSlide(
                    ProfileInfo(
                      icon: Icons.system_security_update_warning,
                      subtitle: "Tentang Aplikasi",
                      showTitle: false,
                      showChevron: true,
                      showdetector: false,
                    ),
                  ),
                  AnimateUtils.fadeScaleSlide(
                    ProfileInfo(
                      icon: Icons.info_outline_rounded,
                      subtitle: "Help Center",
                      showTitle: false,
                      showChevron: true,
                      showdetector: false,
                    ),
                  ),
                  AnimateUtils.fadeScaleSlide(
                    ProfileInfo(
                      icon: Icons.question_answer_outlined,
                      subtitle: "FAQ",
                      showTitle: false,
                      showChevron: true,
                      showdetector: false,
                    ),
                  ),
                  AnimateUtils.fadeScaleSlide(
                    ProfileInfo(
                      icon: Icons.logout_rounded,
                      subtitle: "Logout",
                      showTitle: false,
                      showChevron: true,
                      showdetector: true,
                      onTap:
                          () => Get.dialog(
                            Dialog(
                              shadowColor: AppColors.light,
                              backgroundColor: AppColors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 2,
                              child: IntrinsicHeight(
                                child: Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 12,
                                          horizontal: 12,
                                        ),
                                        child: Text(
                                          "Apakah anda yakin ingin keluar?",
                                          style: GoogleFonts.montserrat(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          TextButton(
                                            onPressed: () => Get.back(),
                                            child: Text("Cancel"),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              box.delete();
                                              Get.offAllNamed(
                                                AppRoutes.onboarding,
                                              );
                                            },
                                            child: Text("Logout"),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
