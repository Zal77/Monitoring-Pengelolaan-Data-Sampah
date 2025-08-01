class DriverModel {
  final int id;
  final String nama;
  // final String email;
  final String noTelephone;
  final String alamat;
  final String role;
  final String uptd;

  DriverModel({
    required this.id,
    required this.nama,
    // required this.email,
    required this.noTelephone,
    required this.alamat,
    required this.role,
    required this.uptd,
  });

  factory DriverModel.fromMap(Map<String, dynamic> map) {
    return DriverModel(
      id: map['id'],
      nama: map['nama'],
      // email: map['email'],
      noTelephone: map['no_telephone'],
      alamat: map['alamat'],
      role: map['role'],
      uptd: map['nama_uptd'],
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      // 'email': email,
      'no_telephone': noTelephone,
      'alamat': alamat,
      'role': role,
      'nama_uptd': uptd,
    };
  }
}
