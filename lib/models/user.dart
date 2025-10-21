/// Модель данных для пользователя
class User {
  final String username;
  final String password;

  User({
    required this.username,
    required this.password,
  });

  /// Преобразование в JSON
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
    };
  }

  /// Создание из JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      username: json['username'] as String,
      password: json['password'] as String,
    );
  }
}
