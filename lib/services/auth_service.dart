import '../models/user.dart';

/// Сервис аутентификации
class AuthService {
  // Захардкоженные учетные данные для демонстрации
  static const String _validUsername = 'admin';
  static const String _validPassword = '1234';

  User? _currentUser;

  User? get currentUser => _currentUser;

  bool get isAuthenticated => _currentUser != null;

  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));

    // Проверка учетных данных
    if (username == _validUsername && password == _validPassword) {
      _currentUser = User(username: username, password: password);
      return true;
    }

    return false;
  }

  Future<void> logout() async {
    _currentUser = null;
  }
}
