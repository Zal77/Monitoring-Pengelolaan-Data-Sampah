import 'package:flutter/material.dart';

class SemiCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // Define a custom path to create a stylish clipped shape
    Path path = Path();
    path.lineTo(0, size.height - 90); // Turun lebih sedikit sebelum lengkungan
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 60, // Lengkungan lebih mulus
      size.width,
      size.height - 90,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
