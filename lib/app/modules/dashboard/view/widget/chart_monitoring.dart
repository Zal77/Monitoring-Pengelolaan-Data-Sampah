import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../styles/app_colors.dart';
import '../../controller/chart_controller.dart';

class ChartMonitoring extends StatelessWidget {
  final String headerText;
  final Widget value;
  final List<String> timePeriods;

  const ChartMonitoring({
    super.key,
    required this.headerText,
    required this.value,
    required this.timePeriods,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: AppColors.nonactivate,
      color: AppColors.white,
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Row(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Volume Sampah",
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Wrap(
                      alignment: WrapAlignment.end,
                      runAlignment: WrapAlignment.end,
                      crossAxisAlignment: WrapCrossAlignment.end,
                      spacing: 4,
                      children: [
                        value,
                        Text(
                          "Kg",
                          style: GoogleFonts.montserrat(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Expanded(
                  child: Text(
                    headerText,
                    style: GoogleFonts.montserrat(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.end,
                    maxLines: 2,
                    overflow: TextOverflow.clip,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 50,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: timePeriods.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.all(4),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        elevation: index == 0 ? 1 : 0,
                        backgroundColor:
                            index == 0 ? Color(0xFFFFF2AF) : Colors.transparent,
                        foregroundColor: Color(0xFF000000),
                        textStyle: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                        side: BorderSide(
                          color:
                              index != 0
                                  ? Color(0xFF000000)
                                  : Colors.transparent,
                          width: 1,
                        ),
                      ),
                      child: Text(timePeriods[index]),
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              height: 200,
              child: SfCartesianChart(
                primaryXAxis: CategoryAxis(interval: 1, labelRotation: 90),
                trackballBehavior: TrackballBehavior(
                  enable: true,
                  activationMode: ActivationMode.singleTap,
                  tooltipSettings: InteractiveTooltip(
                    enable: true,
                    color: Colors.black,
                    textStyle: TextStyle(color: Colors.white),
                  ),
                  markerSettings: TrackballMarkerSettings(color: Colors.amber),
                ),
                series: <SplineSeries<DataMonitoring, String>>[
                  SplineSeries<DataMonitoring, String>(
                    dataSource: <DataMonitoring>[
                      DataMonitoring('Jan', 35),
                      DataMonitoring('Feb', 28),
                      DataMonitoring('Mar', 70),
                      DataMonitoring('Apr', 32),
                      DataMonitoring('May', 60),
                      DataMonitoring('Jun', 80),
                      DataMonitoring('Jul', 40),
                      DataMonitoring('Aug', 45),
                      DataMonitoring('Sep', 65),
                      DataMonitoring('Okt', 65),
                      DataMonitoring('Nov', 70),
                      DataMonitoring('Des', 80),
                    ],
                    xValueMapper: (DataMonitoring percent, _) => percent.year,
                    yValueMapper:
                        (DataMonitoring percent, _) => percent.percent,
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
