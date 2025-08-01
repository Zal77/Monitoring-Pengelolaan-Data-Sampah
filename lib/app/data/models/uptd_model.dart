class UptdModel {
  final int idUptd;
  final String namaUptd;

  UptdModel({required this.idUptd, required this.namaUptd});

  factory UptdModel.fromMap(Map<String, dynamic> map) {
    return UptdModel(idUptd: map['id_uptd'], namaUptd: map['nama_uptd']);
  }

  Map<String, dynamic> toMap() {
    return {'id_uptd': idUptd, 'nama': namaUptd};
  }
}
