import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart'; // Import model yang baru kita buat

class UserApiService {
  final String _baseUrl = "https://limarotiduaikan-production.up.railway.app";

  // Fungsi untuk mengambil token dari SharedPreferences
  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    // Kita ambil token yang kita simpan saat login
    return prefs.getString('auth_token');
  }

  // Fungsi untuk mendapatkan data profil pengguna
  Future<User> getUserProfile() async {
    final String? token = await _getToken();

    if (token == null) {
      throw Exception('Token tidak ditemukan. Silakan login kembali.');
    }

    try {
      final response = await http.get(
        Uri.parse("$_baseUrl/api/v1/users/me"),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          // 🔑 INI PENTING: Mengirimkan token di header
          'Authorization': 'Bearer $token', 
        },
      ).timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // Jika sukses, API mengembalikan data di dalam key 'data'
        // Kita ubah JSON Map menjadi objek User
        return User.fromJson(data['data']);
      } 
      else if (response.statusCode == 401) {
        // 401 berarti token tidak valid atau kadaluarsa
        // Anda bisa tambahkan logic logout otomatis di sini jika mau
        throw Exception('Sesi Anda telah habis. Silakan login kembali.');
      } 
      else {
        // Handle error server lainnya
        throw Exception('Gagal mengambil data profil: ${data['message']}');
      }
    } catch (e) {
      // Handle error koneksi atau timeout
      print("Error getUserProfile: $e");
      throw Exception('Terjadi masalah koneksi.');
    }
  }
  
  // Nanti Anda bisa tambahkan fungsi updateUserProfile (PUT) di sini
}