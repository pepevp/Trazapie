import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';

class AuthService {
  final ApiService _api = ApiService();
  static const String _keyUserId = 'usuarioId';
  static const String _keyUserName = 'usuarioNombre';

  Future<bool> login(String email, String password) async {
    try {
      final response = await _api.post('/api/login', {
        'email': email,
        'password': password,
      });

      if (response['success'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_keyUserId, response['userId'].toString());
        await prefs.setString(_keyUserName, response['nombre'].toString());
        return true;
      }
      return false;
    } catch (e) {
      // Rethrow to handle UI error message
      rethrow;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_keyUserId);
  }

  Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserName);
  }
}
