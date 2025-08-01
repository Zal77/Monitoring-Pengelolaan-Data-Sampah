class JenisTpsModel {
  final int id;
  final String jenisTps;
  final num jumlahTps;

  JenisTpsModel({
    required this.id,
    required this.jenisTps,
    required this.jumlahTps,
  });

  factory JenisTpsModel.fromMap(Map<String, dynamic> map) {
    return JenisTpsModel(
      id: map['id'],
      jenisTps: map['jenis_tps'],
      jumlahTps: map['total'],
    );
  }
  Map<String, dynamic> toMap() {
    return {'id': id, 'jenis': jenisTps, 'total': jumlahTps};
  }
}
