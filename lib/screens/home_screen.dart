import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'dummy_screens.dart';
import 'cart_screen.dart';
import 'account_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; // State untuk mengelola indeks tab yang dipilih

  // Daftar widget untuk setiap tab di navbar
  final List<Widget> _widgetOptions = <Widget>[
    const BerandaScreen(),
    const CartScreen(),
    const AccountScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar Kustom (Hanya muncul di Tab Beranda)
      appBar: (_selectedIndex == 0)
          ? AppBar(
              toolbarHeight: 70, // Tinggi yang cukup untuk tombol search
              backgroundColor: AppColors.primaryDarkGreen,
              // Tombol Search (di tengah atas)
              title: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari di Fruit Shop...',
                    hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.only(top: 8, left: 10),
                  ),
                ),
              ),
              // Logo Keranjang (pojok kanan atas)
              actions: [
                IconButton(
                  icon: const Icon(
                    Icons.shopping_cart_outlined,
                    color: Colors.white,
                    size: 28,
                  ),
                  onPressed: () {
                    // Pindah ke tab keranjang saat diklik
                    _onItemTapped(1);
                  },
                ),
                const SizedBox(width: 10),
              ],
            )
          : null, // Tidak menampilkan App Bar di tab lain

      body: Center(
        child: _widgetOptions.elementAt(
          _selectedIndex,
        ), // Menampilkan konten tab yang dipilih
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          // ✅ Sudah menggunakan CartScreen, nama label tetap 'Keranjang'
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Keranjang',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.accentGreen, // Warna ikon/label aktif
        unselectedItemColor: Colors.grey, // Warna ikon/label non-aktif
        onTap: _onItemTapped,
      ),
    );
  }
}
