import 'package:flutter/material.dart';

class RiwayatPembelianBBM extends StatelessWidget {
  const RiwayatPembelianBBM({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Riwayat Pembelian BBM"),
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
      ), // Placeholder for the body
    );
  }
}
