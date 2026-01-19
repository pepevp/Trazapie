import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';

class UserService {
  final ApiService _api = ApiService();
  static const String _keyUserId = 'usuarioId';

  Future<Map<String, dynamic>> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_keyUserId);
    if (userId == null) throw Exception('Usuario no identificado');

    return await _api.get('/api/usuario/$userId');
  }

  Future<bool> updateProfile(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_keyUserId);
    if (userId == null) throw Exception('Usuario no identificado');

    try {
      await _api.put('/api/usuario/$userId', data);
      return true;
    } catch (e) {
      return false;
    }
  }
}
