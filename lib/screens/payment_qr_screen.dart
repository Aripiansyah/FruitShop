import 'package:flutter/material.dart';
import '../utils/app_colors.dart'; // Pastikan path ke AppColors benar

class PaymentQrScreen extends StatelessWidget {
  final String paymentMethod;
  final String productName;
  final String totalAmount; // Total pembayaran dari TransactionScreen

  const PaymentQrScreen({
    required this.paymentMethod,
    required this.productName,
    required this.totalAmount,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // URL dummy untuk gambar QR Code (bisa diganti dengan generator QR real)
    // Contoh: URL untuk QR code 'Hello World'
    final String qrCodeImageUrl =
        'https://api.qrserver.com/v1/create-qr-code/?size=150x150&data=Pembayaran_${paymentMethod}_${productName.replaceAll(' ', '_')}_${totalAmount.replaceAll('Rp ', '')}';

    // Atau bisa juga menggunakan gambar QR statis dari assets jika ada
    // final String qrCodeAssetPath = 'assets/images/dummy_qr.png';

    return Scaffold(
      appBar: AppBar(
        title: Text('Pembayaran dengan $paymentMethod'),
        backgroundColor: AppColors.primaryDarkGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Scan QR Code ini untuk menyelesaikan pembayaran ${productName}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),

              // 📸 Tampilan QR Code 📸
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 3,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Image.network(
                  // Menggunakan Image.network untuk QR Code dari URL
                  qrCodeImageUrl,
                  width: 250,
                  height: 250,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback jika gambar QR code gagal dimuat
                    return const Icon(
                      Icons.qr_code_2,
                      size: 250,
                      color: Colors.grey,
                    );
                  },
                ),
                // Jika ingin menggunakan QR statis dari assets:
                // child: Image.asset(
                //   qrCodeAssetPath,
                //   width: 250,
                //   height: 250,
                //   fit: BoxFit.contain,
                // ),
              ),

              const SizedBox(height: 30),
              Text(
                'Jumlah yang harus dibayar: ${totalAmount}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accentGreen,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Instruksi: Buka aplikasi ${'E-Wallet Anda'} dan pilih menu "Scan QR" untuk melanjutkan pembayaran.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 40),

              // Tombol "Selesai Pembayaran" (Dummy)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Setelah pembayaran, bisa kembali ke halaman beranda atau menampilkan sukses
                    Navigator.of(context).popUntil(
                      (route) => route.isFirst,
                    ); // Kembali ke halaman awal
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Pembayaran Berhasil!'),
                        backgroundColor: AppColors.primaryDarkGreen,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryDarkGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Saya Sudah Bayar',
                    style: TextStyle(fontSize: 16),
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
