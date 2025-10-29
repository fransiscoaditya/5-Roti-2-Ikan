import 'package:flutter/material.dart';
import '../api_services/user_api_service.dart';
import '../models/user_model.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Buat instance dari service
  final UserApiService _userApiService = UserApiService();
  // Buat Future untuk menyimpan data user
  late Future<User> _userProfileFuture;

  @override
  void initState() {
    super.initState();
    // Panggil API saat halaman pertama kali dibuka
    _userProfileFuture = _userApiService.getUserProfile();
  }

  // Fungsi untuk menampilkan data
  Widget _buildProfileView(User user) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Center(
          child: Column(
            children: [
              // 👤 Tampilkan foto profil atau ikon default
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.teal.shade100,
                // Cek jika URL gambar tidak kosong
                backgroundImage: user.profilePictureUrl.isNotEmpty
                    ? NetworkImage(user.profilePictureUrl)
                    : null,
                child: user.profilePictureUrl.isEmpty
                    ? Icon(
                        Icons.person,
                        size: 50,
                        color: Colors.teal.shade800,
                      )
                    : null,
              ),
              const SizedBox(height: 16),
              Text(
                user.fullName,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text(
                'Bergabung sejak: ${user.createdAt.day}/${user.createdAt.month}/${user.createdAt.year}',
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Divider(),
        // --- Informasi Akun ---
        ListTile(
          leading: const Icon(Icons.email, color: Colors.teal),
          title: const Text('Email'),
          subtitle: Text(user.email),
        ),
        ListTile(
          leading: const Icon(Icons.phone, color: Colors.teal),
          title: const Text('Nomor HP'),
          subtitle: Text(user.phoneNumber),
        ),
        // Tombol untuk Edit Profile (fitur selanjutnya)
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            // Nanti kita buat halaman Edit Profile
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Fitur edit profil belum dibuat.')),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
          ),
          child: const Text('Edit Profil'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      backgroundColor: Colors.white,
      // Gunakan FutureBuilder untuk menangani data async
      body: FutureBuilder<User>(
        future: _userProfileFuture,
        builder: (context, snapshot) {
          // 1. Saat data sedang di-load
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // 2. Jika terjadi error (koneksi, token, dll)
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text('Error: ${snapshot.error}'),
              ),
            );
          }
          // 3. Jika data berhasil didapat
          if (snapshot.hasData) {
            return _buildProfileView(snapshot.data!);
          }
          // 4. Default case (seharusnya tidak terjadi)
          return const Center(child: Text('Tidak ada data.'));
        },
      ),
    );
  }
}