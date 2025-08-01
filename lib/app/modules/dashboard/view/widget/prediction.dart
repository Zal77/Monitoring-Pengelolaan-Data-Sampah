import 'package:aplikasi_pemrosesan_data_sampah/app/modules/dashboard/controller/chart_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../styles/app_colors.dart';

class Predictionmonitoring extends StatelessWidget {
  const Predictionmonitoring({super.key});
  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: AppColors.nonactivate,
      color: AppColors.white,
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Prediksi Volume Sampah",
                  style: GoogleFonts.montserrat(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Tooltip(
                  margin: EdgeInsets.symmetric(horizontal: 32),
                  message:
                      'Prediksi volume sampah ini dihitung berdasarkan data historis hasil ritasi sampah sebelumnya menggunakan model machine learning.',
                  child: IconButton(
                    iconSize: 16,
                    constraints: BoxConstraints(minWidth: 20, minHeight: 20),
                    padding: EdgeInsets.zero,
                    onPressed: () {},
                    icon: Icon(
                      CupertinoIcons.question_circle_fill,
                      color: AppColors.nonactivate,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(
              height: 250,
              child: SfCartesianChart(
                primaryXAxis: DateTimeAxis(
                  intervalType: DateTimeIntervalType.months,
                  interval: 1,
                  edgeLabelPlacement: EdgeLabelPlacement.shift,
                  labelRotation: 90,
                ),
                trackballBehavior: TrackballBehavior(
                  enable: true,
                  activationMode: ActivationMode.singleTap,
                  tooltipSettings: InteractiveTooltip(
                    enable: true,
                    color: Colors.black,
                    textStyle: TextStyle(color: Colors.white),
                  ),
                  markerSettings: TrackballMarkerSettings(
                    color: AppColors.secondary,
                  ),
                ),
                series: <SplineSeries<Data, DateTime>>[
                  SplineSeries<Data, DateTime>(
                    dataSource: [
                      Data(DateTime(2024, 1), 35),
                      Data(DateTime(2024, 2), 28),
                      Data(DateTime(2024, 3), 70),
                      Data(DateTime(2024, 4), 32),
                      Data(DateTime(2024, 5), 60),
                      Data(DateTime(2024, 6), 80),
                      Data(DateTime(2024, 7), 40),
                      Data(DateTime(2024, 8), 45),
                      Data(DateTime(2024, 9), 65),
                      Data(DateTime(2024, 10), 65),
                      Data(DateTime(2024, 11), 70),
                      Data(DateTime(2024, 12), 80),
                    ],
                    xValueMapper: (Data data, _) => data.date,
                    yValueMapper: (Data data, _) => data.percent,
                    dataLabelSettings: DataLabelSettings(
                      isVisible: true,
                      textStyle: TextStyle(
                        color: AppColors.white,
                        fontSize: 10,
                      ),
                    ),
                    color: AppColors.primary,
                    width: 3,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
