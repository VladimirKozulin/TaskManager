import '../models/user.dart';

/// Сервис аутентификации
/// Управляет входом пользователя в систему
class AuthService {
  // Захардкоженные учетные данные для демонстрации
  static const String _validUsername = 'admin';
  static const String _validPassword = '1234';

  User? _currentUser;

  /// Получить текущего пользователя
  User? get currentUser => _currentUser;

  /// Проверка, авторизован ли пользователь
  bool get isAuthenticated => _currentUser != null;

  /// Вход в систему
  /// Возвращает true при успешной аутентификации, false - при неудаче
  Future<bool> login(String username, String password) async {
    // Имитация задержки сетевого запроса
    await Future.delayed(const Duration(milliseconds: 500));

    // Проверка учетных данных
    if (username == _validUsername && password == _validPassword) {
      _currentUser = User(username: username, password: password);
      return true;
    }

    return false;
  }

  /// Выход из системы
  Future<void> logout() async {
    _currentUser = null;
  }
}
