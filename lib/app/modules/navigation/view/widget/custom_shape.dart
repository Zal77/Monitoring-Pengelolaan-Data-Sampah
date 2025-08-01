import 'package:flutter/material.dart';

class CustomShape extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // Define a custom path to create a stylish clipped shape
    Path path = Path();
    path.moveTo(0, size.height); // Mulai dari kiri bawah
    path.lineTo(0, size.height / 2); // Garis lurus ke atas (bagian kiri)

    // Membuat lengkungan di atas
    path.quadraticBezierTo(
      size.width / 2,
      -20, // Titik tengah sebagai puncak lengkungan
      size.width,
      size.height / 2, // Turun ke kanan atas
    );

    path.lineTo(size.width, size.height); // Garis lurus ke bawah (bagian kanan)
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
