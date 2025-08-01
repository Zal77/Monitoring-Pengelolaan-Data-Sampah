import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileInfo extends StatelessWidget {
  final IconData icon;
  final String? title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool showTitle;
  final bool showChevron;
  final bool showdetector;
  const ProfileInfo({
    this.title,
    this.onTap,
    required this.icon,
    required this.subtitle,
    required this.showTitle,
    required this.showChevron,
    required this.showdetector,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return showdetector == true
        ? InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 16,
                  children: [
                    Icon(icon),
                    Container(height: 24, width: 1, color: Colors.black),
                    showTitle && title != null
                        ? Column(
                          spacing: 2,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title!,
                              style: GoogleFonts.montserrat(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              subtitle,
                              style: GoogleFonts.montserrat(fontSize: 14),
                            ),
                          ],
                        )
                        : Text(
                          subtitle,
                          style: GoogleFonts.montserrat(fontSize: 14),
                        ),
                  ],
                ),
                if (showChevron) Icon(Icons.chevron_right_rounded, size: 28),
              ],
            ),
          ),
        )
        : Padding(
          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 16,
                children: [
                  Icon(icon),
                  Container(height: 24, width: 1, color: Colors.black),

                  showTitle && title != null
                      ? Column(
                        spacing: 2,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title!,
                            style: GoogleFonts.montserrat(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            subtitle,
                            style: GoogleFonts.montserrat(fontSize: 14),
                          ),
                        ],
                      )
                      : Text(
                        subtitle,
                        style: GoogleFonts.montserrat(fontSize: 14),
                      ),
                ],
              ),
              if (showChevron) Icon(Icons.chevron_right_rounded, size: 28),
            ],
          ),
        );
  }
}
