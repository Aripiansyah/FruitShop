import 'package:flutter/material.dart';
import 'package:fruit_shop/screens/login_screen.dart';
import 'login_register_layout.dart';
import '../widgets/custom_input_field.dart';
import '../utils/app_colors.dart';
import '../widgets/slide_transition_route.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LoginRegisterLayout(
      headerText: 'Registration', // Teks di atas kartu
      cardContent: Column(
        mainAxisSize: MainAxisSize.min,
        children: const <Widget>[
          Text(
            'Daftarkan akun anda',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDarkGreen,
            ),
          ),
          SizedBox(height: 15),

          CustomInputField(
            hintText: 'Your username...',
            icon: Icons.person_outline,
          ),

          CustomInputField(
            hintText: 'Your email...',
            icon: Icons.email_outlined,
          ),

          CustomInputField(
            hintText: 'Your password...',
            icon: Icons.lock_outline,
            isPassword: true,
          ),
        ],
      ),
      bottomNavigation: Column(
        children: [
          // Tombol Daftar
          ElevatedButton(
            onPressed: () {
              // LOGIKA DAFTAR
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accentGreen,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Daftar',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Teks "Sudah memiliki akun? Masuk"
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                SlideTransitionRoute(
                  page: const LoginScreen(),
                  direction: AxisDirection
                      .left, // Geser layar Register dari Kanan ke Kiri
                ),
              );
            },
            child: const Text(
              'Sudah memiliki akun? Masuk',
              style: TextStyle(color: AppColors.primaryDarkGreen),
            ),
          ),
        ],
      ),
    );
  }
}
