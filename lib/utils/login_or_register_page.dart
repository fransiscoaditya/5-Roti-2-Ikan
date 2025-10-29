import 'package:flutter/material.dart';
import '../screens/login_page.dart';
import '../screens/register_page.dart';

class LoginOrRegisterPage extends StatefulWidget {
  const LoginOrRegisterPage({super.key});

  @override
  State<LoginOrRegisterPage> createState() => _LoginOrRegisterPageState();
}

class _LoginOrRegisterPageState extends State<LoginOrRegisterPage> {
  // Awalnya, tampilkan halaman login
  bool showLoginPage = true;

  // Fungsi untuk ganti halaman
  void togglePages() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      // Tampilkan LoginPage dan berikan fungsi toggle
      return LoginPage(onTap: togglePages);
    } else {
      // Tampilkan RegisterPage dan berikan fungsi toggle
      return RegisterPage(onTap: togglePages);
    }
  }
}