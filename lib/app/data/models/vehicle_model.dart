class VehicleModel {
  final int id;
  final String namaDriver;
  final String namaUptd;
  final String noPolisi;
  final String jenisKendaraan;
  final String? kapasitasAngkut;

  VehicleModel({
    required this.id,
    required this.namaDriver,
    required this.namaUptd,
    required this.noPolisi,
    required this.jenisKendaraan,
    this.kapasitasAngkut,
  });

  factory VehicleModel.fromMap(Map<String, dynamic> map) {
    return VehicleModel(
      id: map['id'],
      namaDriver: map['name'],
      namaUptd: map['nama_uptd'],
      noPolisi: map['no_polisi'],
      jenisKendaraan: map['jenis_kendaraan'],
      kapasitasAngkut: map['kapasitas_angkutan'] ?? "tidak diketahui",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': namaDriver,
      'nama_uptd': namaUptd,
      'no_polisi': noPolisi,
      'jenis_kendaraan': jenisKendaraan,
      'kapasitas_angkutan': kapasitasAngkut,
    };
  }
}
