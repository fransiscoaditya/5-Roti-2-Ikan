import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Import ini untuk formatting
import '../api_services/auth_api_service.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? onTap;
  const RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final AuthApiService _authApiService = AuthApiService();

  final _fullNameController = TextEditingController();
  
  // --- PERUBAHAN 1: Controller tidak lagi di-init di sini ---
  final TextEditingController _phoneController = TextEditingController();
  // --------------------------------------------------------

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  // --- PERUBAHAN 2: Hapus listener dari initState ---
  @override
  void initState() {
    super.initState();
    // Kita tidak perlu set teks awal atau listener lagi
    // _phoneController = TextEditingController(text: "+62"); // <-- HAPUS
    // _phoneController.addListener(...); // <-- HAPUS SEMUA LISTENER
  }
  // ------------------------------------------------

  // --- PERUBAHAN 3: dispose ---
  // Pastikan _phoneController ada di dispose
  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
  // ----------------------------------

  void _register() async {
    // 1. Cek password match
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password tidak sama!")),
      );
      return;
    }

    // 2. Cek field kosong
    if (_fullNameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Semua field wajib diisi!")),
      );
      return;
    }
    
    // --- TAMBAHAN VALIDASI BARU ---
    // 3. Cek panjang password (sesuai aturan backend)
    if (_passwordController.text.trim().length < 8) {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password minimal harus 8 karakter.")),
      );
      return;
    }
    // --- AKHIR TAMBAHAN ---

    // 4. Cek panjang nomor HP
    if (_phoneController.text.trim().length < 8) {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Nomor HP tidak valid (minimal 8 digit).")),
      );
      return;
    }

    setState(() { _isLoading = true; });

    String formattedPhoneNumber = "+62" + _phoneController.text.trim();

    Map<String, dynamic> result = await _authApiService.register(
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      phoneNumber: formattedPhoneNumber,
    );


  

    if (mounted) { setState(() { _isLoading = false; }); }

    if (result['success']) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Registrasi berhasil! Silakan login.")),
      );
      widget.onTap!();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal: ${result['message']}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: _isLoading
              ? const CircularProgressIndicator()
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Ganti ini dengan logo jika kamu mau
                    Icon(Icons.person_add, size: 80, color: Colors.teal[700]),
                    const SizedBox(height: 30),
                    Text(
                      "Buat Akun Baru",
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800]),
                    ),
                    const SizedBox(height: 30),

                    TextFormField(
                      controller: _fullNameController,
                      decoration: const InputDecoration(
                        labelText: "Nama Lengkap",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.email),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _phoneController,
                      decoration: const InputDecoration(
                        labelText: "Nomor HP",
                        hintText: "8123456789", 
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.phone),
                        prefixText: "+62 ", // Ini akan menampilkan +62
                      ),
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly
                      ],
                    ),
                    // ------------------------------------------

                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock),
                      ),
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _confirmPasswordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: "Konfirmasi Password",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock_outline),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // ... sisa widget (Tombol Daftar & Link Login) ...
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _register,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text(
                          "Daftar",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Sudah punya akun?",
                            style: TextStyle(color: Colors.grey[700])),
                        const SizedBox(width: 4),
                        GestureDetector(
                          onTap: widget.onTap,
                          child: const Text(
                            "Login di sini",
                            style: TextStyle(
                              color: Colors.teal,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
        ),
      ),
    );
  }
}