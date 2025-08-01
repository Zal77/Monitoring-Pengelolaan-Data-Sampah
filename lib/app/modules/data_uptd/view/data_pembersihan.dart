import 'package:flutter/material.dart';

class RiwayatPembersihanTPS extends StatelessWidget {
  const RiwayatPembersihanTPS({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Riwayat Pembersihan TPS"),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        toolbarHeight: 70,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      // Placeholder for the body
    );
  }
}
