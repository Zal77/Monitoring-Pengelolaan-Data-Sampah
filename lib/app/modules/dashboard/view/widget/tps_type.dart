import 'package:flutter/material.dart';

import '../../../../styles/app_colors.dart';

class TpsType extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  const TpsType({
    required this.label,
    required this.value,
    required this.icon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.55,
      child: Card(
        elevation: 2,
        shadowColor: AppColors.nonactivate,
        color: AppColors.white,
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: Theme.of(context).textTheme.bodyLarge),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    value,
                    style: TextStyle(fontSize: 24, color: AppColors.primary),
                  ),
                  Icon(icon, size: 36, color: AppColors.primary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
