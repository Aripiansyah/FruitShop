import 'package:flutter/material.dart';
import 'login_register_layout.dart';
import '../widgets/custom_input_field.dart';
import '../utils/app_colors.dart';
import 'register_screen.dart';
import '../widgets/slide_transition_route.dart';
// Asumsikan Anda memiliki layar "Home" sederhana untuk navigasi setelah login
import 'home_screen.dart'; // <-- Pastikan Anda membuat file ini

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 1. Controller untuk mengambil input dari field
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Kredensial hardcoded untuk contoh tugas
  final String correctUsername = '1';
  final String correctPassword = '1';

  void _handleLogin() {
    final enteredUsername = _usernameController.text;
    final enteredPassword = _passwordController.text;

    // 2. Logika validasi
    if (enteredUsername == correctUsername &&
        enteredPassword == correctPassword) {
      // Login Sukses
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login Berhasil! Selamat datang!'),
          backgroundColor: AppColors.accentGreen,
        ),
      );
      // Navigasi ke layar Home/Dashboard
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      // Login Gagal
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Username atau Password salah!'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoginRegisterLayout(
      headerText: 'Log in',
      cardContent: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Text(
            'Masuk ke akun anda',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDarkGreen,
            ),
          ),
          const SizedBox(height: 15),

          // 3. Hubungkan CustomInputField dengan Controller
          CustomInputField(
            hintText: 'Your username...',
            icon: Icons.person_outline,
            controller: _usernameController, // <-- Controller
          ),

          CustomInputField(
            hintText: 'Your password...',
            icon: Icons.lock_outline,
            isPassword: true,
            controller: _passwordController, // <-- Controller
          ),
        ],
      ),
      bottomNavigation: Column(
        children: [
          // Tombol Masuk
          ElevatedButton(
            // 4. Panggil fungsi _handleLogin() saat tombol ditekan
            onPressed: _handleLogin,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentGreen,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Masuk',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Teks "Belum memiliki akun? Daftar" (Navigasi ke Register)
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                SlideTransitionRoute(
                  page: const RegisterScreen(),
                  direction: AxisDirection.left,
                ),
              );
            },
            child: const Text(
              'Belum memiliki akun? Daftar',
              style: TextStyle(color: AppColors.primaryDarkGreen),
            ),
          ),
        ],
      ),
    );
  }
}
