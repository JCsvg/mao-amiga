enum AppRole { usuario, ong }

class AppUser {
  const AppUser({
    required this.email,
    required this.password,
    required this.role,
    required this.name,
  });

  final String email;
  final String password;
  final AppRole role;
  final String name;

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      email: json['email'] as String,
      password: json['password'] as String,
      role: json['role'] == 'ong' ? AppRole.ong : AppRole.usuario,
      name: json['name'] as String,
    );
  }
}
