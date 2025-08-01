import 'package:aplikasi_pemrosesan_data_sampah/app/data/models/user_model.dart';

class LoginModel {
  final String token;
  final UserModel user;

  LoginModel({required this.token, required this.user});

  factory LoginModel.fromMap(Map<String, dynamic> map) {
    return LoginModel(
      token: map['token'] ?? '',
      user: UserModel.fromMap(map['user']),
    );
  }

  Map<String, dynamic> toMap() {
    return {'token': token, 'user': user.toMap()};
  }
}
