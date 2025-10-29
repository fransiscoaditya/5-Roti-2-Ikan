import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthApiService {
  final String _baseUrl = "https://limarotiduaikan-production.up.railway.app";
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      Map<String, dynamic> requestBodyMap = {
        'email': email,
        'password_hash': password, 
      };
      String jsonBody = jsonEncode(requestBodyMap);
      
      print("========================================");
      print("JSON:");
      print(jsonBody);
      print("========================================");

      final response = await http.post(
        Uri.parse("$_baseUrl/api/v1/auth/login"),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonBody,
      ).timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        String token = data['data']['access_token'];
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', token);
        return {'success': true};
      } else {
        return {'success': false, 'message': data['message']};
      }
    } catch (e) {
      print("Error login: $e");
      return {'success': false, 'message': 'Terjadi masalah koneksi.'};
    }
  }

  // FUNGSI REGISTER (DIPERBAIKI)
  Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
    String profilePictureUrl = "",
  }) async {
    try {
      Map<String, dynamic> requestBodyMap = {
        'full_name': fullName,
        'email': email,
        // --- PERUBAHAN DI SINI ---
        'password_hash': password, // Diubah dari 'password'
        // --- AKHIR PERUBAHAN ---
        'phone_number': phoneNumber,
        'profile_picture_url': profilePictureUrl,
      };
      
      String jsonBody = jsonEncode(requestBodyMap);

      print("========================================");
      print("MENGIRIM JSON REGISTRASI KE SERVER:");
      print(jsonBody); // Ini akan menampilkan JSON yang baru
      print("========================================");

      final response = await http.post(
        Uri.parse("$_baseUrl/api/v1/auth/register"),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonBody,
      ).timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);

      if (response.statusCode == 201) {
        return {'success': true, 'message': data['message']};
      } else if (response.statusCode == 409) {
        return {'success': false, 'message': data['message']};
      } else if (response.statusCode == 500) {
        return {'success': false, 'message': data['message']};
      } else {
        // Ini akan menangani error "invalid request body" (400)
        return {
          'success': false,
          'message': data['message'] ?? 'Terjadi error tidak diketahui'
        };
      }
    } catch (e) {
      print("Error register: $e");
      return {'success': false, 'message': 'Terjadi masalah koneksi.'};
    }
  }

  // FUNGSI LOGOUT (Tidak berubah)
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }
}