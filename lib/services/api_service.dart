import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class ApiService {
  // IMPORTANT: Change this to your local IP for physical device testing
  // For Android Emulator use: http://10.0.2.2:3000
  static const String baseUrl = 'http://192.168.1.37:3000'; 
  
  final Logger _logger = Logger();

  Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl$endpoint');
    try {
      _logger.d('POST Request: $url');
      _logger.d('Body: $data');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      _logger.d('Response Status: ${response.statusCode}');
      _logger.d('Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      _logger.e('API Error: $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<Map<String, dynamic>> get(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');
    try {
      _logger.d('GET Request: $url');

      final response = await http.get(url);

      _logger.d('Response Status: ${response.statusCode}');
      _logger.d('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      _logger.e('API Error: $e');
      throw Exception('Failed to connect to server: $e');
    }
  }

  Future<Map<String, dynamic>> put(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse('$baseUrl$endpoint');
    try {
      _logger.d('PUT Request: $url');
      _logger.d('Body: $data');

      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      _logger.d('Response Status: ${response.statusCode}');
      _logger.d('Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      _logger.e('API Error: $e');
      throw Exception('Failed to connect to server: $e');
    }
  }
}
