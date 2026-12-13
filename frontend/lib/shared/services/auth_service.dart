import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/app_user.dart';

class AuthService {
  static const _credentialsPath = 'assets/data/credentials.json';

  Future<AppUser?> authenticate(String email, String password) async {
    final raw = await rootBundle.loadString(_credentialsPath);
    final List<dynamic> list = jsonDecode(raw);
    final users = list.map((e) => AppUser.fromJson(e)).toList();

    for (final user in users) {
      if (user.email == email && user.password == password) {
        return user;
      }
    }
    return null;
  }
}
