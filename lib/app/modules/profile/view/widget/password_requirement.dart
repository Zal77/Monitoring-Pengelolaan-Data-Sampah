import 'package:aplikasi_pemrosesan_data_sampah/app/styles/app_colors.dart';
import 'package:flutter/material.dart';

class PasswordRequirement extends StatelessWidget {
  final bool isValid;
  final String text;

  const PasswordRequirement({
    super.key,
    required this.isValid,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 4,
      children: [
        Transform.scale(
          scale: 1.2,
          child: Checkbox(
            value: isValid,
            onChanged: (_) {},
            shape: const CircleBorder(),
            side: const BorderSide(color: AppColors.white),
            activeColor: AppColors.green,
            checkColor: Colors.white,
          ),
        ),
        Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isValid ? AppColors.greenaccent : AppColors.white,
          ),
        ),
      ],
    );
  }
}
