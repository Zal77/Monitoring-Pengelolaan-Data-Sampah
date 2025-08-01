import 'package:flutter/material.dart';

import '../../../../styles/app_colors.dart';

class CardList extends StatelessWidget {
  final String label;
  final VoidCallback dataSupir;
  final VoidCallback dataKendaraan;
  final VoidCallback riwayatPembersihan;
  final VoidCallback riwayatPembelianbbm;
  final Key keyTile;

  const CardList({
    required this.label,
    required this.dataSupir,
    required this.dataKendaraan,
    required this.riwayatPembersihan,
    required this.riwayatPembelianbbm,
    required this.keyTile,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: AppColors.white,
      shadowColor: AppColors.nonactivate,
      child: ExpansionTile(
        key: keyTile,
        title: Text(label),
        leading: Icon(Icons.corporate_fare_outlined),
        textColor: AppColors.primary,
        iconColor: AppColors.primary,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.transparent),
        ),
        children: [
          ListTile(
            leading: const Icon(Icons.contacts_outlined),
            title: Text(
              "Data Supir",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            onTap: () {
              dataSupir();
            },
          ),
          ListTile(
            leading: const Icon(Icons.car_crash_outlined),
            title: Text(
              "Data Kendaraan",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            onTap: () {
              dataKendaraan();
            },
          ),
          ListTile(
            leading: const Icon(Icons.work_history_outlined),
            title: Text(
              "Riwayat Pembersihan TPS",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            onTap: () {
              riwayatPembersihan();
            },
          ),
          ListTile(
            leading: const Icon(Icons.list_alt_rounded),
            title: Text(
              "Riwayat Pembelian BBM",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            onTap: () {
              riwayatPembelianbbm();
            },
          ),
        ],
      ),
    );
  }
}
