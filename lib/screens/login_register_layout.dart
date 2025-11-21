import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class LoginRegisterLayout extends StatelessWidget {
  final String headerText;
  final Widget cardContent;
  final Widget bottomNavigation;

  const LoginRegisterLayout({
    Key? key,
    required this.headerText,
    required this.cardContent,
    required this.bottomNavigation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Media Query untuk mendapatkan tinggi layar
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      // Latar belakang utama: Hijau Gelap
      backgroundColor: AppColors.primaryDarkGreen,
      body: SingleChildScrollView(
        child: SizedBox(
          height:
              screenHeight, // Memastikan konten mengambil tinggi layar penuh
          child: Column(
            children: <Widget>[
              // Area Atas (Header/Padding)
              SizedBox(height: screenHeight * 0.1),

              // Teks Header di Atas Kartu
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Text(
                  headerText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              // Kartu Putih Utama
              Expanded(
                child: Container(
                  width:
                      MediaQuery.of(context).size.width *
                      0.95, // Lebar kartu 85%
                  margin: const EdgeInsets.only(
                    bottom: 200,
                    left: 20,
                    right: 20,
                  ),
                  padding: const EdgeInsets.all(25.0),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo/Header di dalam Kartu
                      const Column(
                        children: [
                          Image(
                            image: AssetImage('assets/images/text-logo.png'),
                            height: 70,
                          ), // Ganti dengan path logo Anda
                          SizedBox(height: 5),
                          Text(
                            'Fruit Shop',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryDarkGreen,
                            ),
                          ),
                          Text(
                            'Go Fruit Shop',
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                          SizedBox(height: 20),
                        ],
                      ),

                      // Konten Form (diberikan dari widget pemanggil)
                      cardContent,

                      const SizedBox(height: 20),

                      // Navigasi Bawah (diberikan dari widget pemanggil)
                      bottomNavigation,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
