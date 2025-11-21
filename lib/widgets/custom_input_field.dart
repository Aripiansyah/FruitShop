import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CustomInputField extends StatelessWidget {
  final String hintText;
  final IconData icon;
  final bool isPassword;
  final TextEditingController? controller;

  const CustomInputField({
    Key? key,
    required this.hintText,
    required this.icon,
    this.isPassword = false,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller, // <-- Hubungkan controller ke TextField
        obscureText: isPassword,
        style: const TextStyle(color: AppColors.primaryDarkGreen),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey[400]),
          prefixIcon: Icon(icon, color: AppColors.primaryDarkGreen, size: 20),

          // --- Kunci Styling ---
          filled: true,
          fillColor: AppColors.cardBackground, // Latar belakang input putih
          contentPadding: const EdgeInsets.symmetric(
            vertical: 15,
            horizontal: 10,
          ),

          // Border saat tidak fokus: Hanya bagian bawah dengan sudut melengkung
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade300, width: 2),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),

          // Border saat fokus: Bagian bawah hijau
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.accentGreen, width: 2),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
        ),
      ),
    );
  }
}
