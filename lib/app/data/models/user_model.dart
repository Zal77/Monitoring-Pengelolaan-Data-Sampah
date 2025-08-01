class UserModel {
  final int? id;
  final String nama;
  final int? idRole;
  final String role;
  final int? uptdId;
  final String? namaUptd;
  final String email;
  final String username;
  final String? noHp;
  final String? avatar;
  final String alamatUser;

  UserModel({
    this.id,
    required this.nama,
    this.idRole,
    required this.role,
    this.uptdId,
    this.namaUptd,
    required this.email,
    required this.username,
    this.noHp,
    this.avatar,
    required this.alamatUser,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      nama: map['nama'],
      idRole: map['id_role'],
      role: map['role'],
      uptdId: map['id_uptd'],
      namaUptd: map['nama_uptd'],
      email: map['email'],
      username: map['username'],
      noHp: map['no_hp'],
      avatar: map['avatar'],
      alamatUser: map['alamat_user'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'id_role': idRole,
      'role': role,
      'id_uptd': uptdId,
      'nama_uptd': namaUptd,
      'email': email,
      'username': username,
      'no_hp': noHp,
      'avatar': avatar,
      'alamat_user': alamatUser,
    };
  }
}
