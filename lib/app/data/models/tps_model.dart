class TpsModel {
  final int id;
  final int? createdBy;
  final int? idUptd;
  final String nama;
  final String? tahun;
  final String? jenisTps;
  final String? lokasi;
  final String? latitude;
  final String? longitude;
  final String? keterangan;
  final String? fotoTps;

  TpsModel({
    required this.id,
    this.createdBy,
    this.idUptd,
    required this.nama,
    this.tahun,
    this.jenisTps,
    this.lokasi,
    this.latitude,
    this.longitude,
    this.keterangan,
    this.fotoTps,
  });

  factory TpsModel.fromMap(Map<String, dynamic> map) {
    return TpsModel(
      id: map['id'],
      createdBy: map['created_by'],
      idUptd: map['id_uptd'],
      nama: map['nama'],
      tahun: map['tahun'],
      jenisTps: map['jenis_tps'],
      lokasi: map['lokasi'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      keterangan: map['keterangan'],
      fotoTps: map['foto_tps'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'created_by': createdBy,
      'id_uptd': idUptd,
      'nama': nama,
      'tahun': tahun,
      'jenis_tps': jenisTps,
      'lokasi': lokasi,
      'latitude': latitude,
      'longitude': longitude,
      'keterangan': keterangan,
      'foto_tps': fotoTps,
    };
  }
}
