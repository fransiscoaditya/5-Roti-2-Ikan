// screens/home_page.dart

import 'package:flutter/material.dart';
import '../api_services/auth_api_service.dart';
import '../utils/login_or_register_page.dart';
import 'profile_page.dart'; // <-- 1. IMPORT HALAMAN BARU

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _logout(BuildContext context) async {
    final AuthApiService authService = AuthApiService();
    await authService.logout();

    if (context.mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginOrRegisterPage()),
        (Route<dynamic> route) => false,
      );
    }
  }

  // --- 2. BUAT FUNGSI NAVIGASI ---
  void _goToProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfilePage()),
    );
  }
  // ---------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halaman Utama"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          // --- 3. TAMBAHKAN TOMBOL PROFIL ---
          IconButton(
            onPressed: () => _goToProfile(context), // Panggil fungsi navigasi
            icon: const Icon(Icons.person),
            tooltip: "Profil",
          ),
          // ---------------------------------
          IconButton(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
          )
        ],
      ),
      body: const Center(
        child: Text(
          "Selamat! Kamu berhasil login.",
          style: TextStyle(fontSize: 20),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}