import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

// --- DATA DUMMY PENGGUNA ---
const String dummyName = 'Sahrul Aripiansyah';
const String dummyEmail = 'sahrularipiansyah4@gmail.com';
const String dummyAddress = 'Jl. Situ Cikumpay No. 123, Kab. Purwakarta, 12345';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Akun Saya',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDarkGreen,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===============================
            // 1. BAGIAN INFORMASI PROFIL
            // ===============================
            _buildProfileInfoCard(context),
            const SizedBox(height: 25),

            // ===============================
            // 2. BAGIAN ALAMAT
            // ===============================
            _buildAddressSection(),
            const SizedBox(height: 25),

            // ===============================
            // 3. BAGIAN PENGATURAN (Tambahan)
            // ===============================
            const Text(
              "Pengaturan & Bantuan",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDarkGreen,
              ),
            ),
            const SizedBox(height: 10),
            _buildSettingOption(
              icon: Icons.notifications_none,
              title: 'Notifikasi',
            ),
            _buildSettingOption(icon: Icons.security, title: 'Ubah Kata Sandi'),
            _buildSettingOption(
              icon: Icons.help_outline,
              title: 'Bantuan & FAQ',
            ),
            const SizedBox(height: 30),

            // ===============================
            // 4. TOMBOL LOG OUT
            // ===============================
            Center(
              child: TextButton.icon(
                onPressed: () {
                  // Tambahkan logika Log Out sesungguhnya di sini
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Anda telah berhasil Log Out.'),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text(
                  'Keluar (Log Out)',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Pembantu: Kartu Info Profil
  Widget _buildProfileInfoCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            // Foto Profil (Icon User)
            CircleAvatar(
              radius: 35,
              backgroundColor: AppColors.primaryDarkGreen.withOpacity(0.1),
              child: const Icon(
                Icons.person,
                size: 40,
                color: AppColors.primaryDarkGreen,
              ),
            ),
            const SizedBox(width: 15),
            // Nama & Email
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    dummyName,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDarkGreen,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dummyEmail,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // Tombol Edit Profil
            IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Halaman Edit Profil dibuka')),
                );
              },
              icon: const Icon(Icons.edit, color: AppColors.accentGreen),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Pembantu: Bagian Alamat
  Widget _buildAddressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Alamat Pengiriman Utama",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDarkGreen,
          ),
        ),
        const SizedBox(height: 10),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ListTile(
            leading: const Icon(
              Icons.location_on_outlined,
              color: AppColors.accentGreen,
            ),
            title: const Text(
              "Alamat Anda",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            subtitle: const Text(
              dummyAddress,
              style: TextStyle(fontSize: 13),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Logika navigasi ke daftar/edit alamat
            },
          ),
        ),
      ],
    );
  }

  // Widget Pembantu: Opsi Pengaturan
  Widget _buildSettingOption({required IconData icon, required String title}) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: AppColors.primaryDarkGreen),
          title: Text(title),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            // Logika aksi pengaturan
          },
        ),
        const Divider(height: 1),
      ],
    );
  }
}
