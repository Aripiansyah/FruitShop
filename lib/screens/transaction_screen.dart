import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../models/cart_item.dart'; // <-- Pastikan Anda mengimpor CartItem
import 'payment_qr_screen.dart';

class TransactionScreen extends StatelessWidget {
  // ✅ PROPERTI BARU: Menerima SEMUA item dari keranjang
  final List<CartItem> cartItems;
  // Total dummy untuk biaya pengiriman (dipertahankan)
  final double shippingFee = 15000;

  const TransactionScreen({required this.cartItems, super.key});

  // ✅ FUNGSI BARU: Menghitung total harga produk dari semua item
  double calculateProductsTotal() {
    double total = 0;
    for (var item in cartItems) {
      total += item.price * item.quantity;
    }
    return total;
  }

  // Fungsi untuk menampilkan Bottom Sheet E-Wallet (dipertahankan)
  void _showPaymentMethodDialog(BuildContext context, double finalTotal) {
    // ... (Fungsi modal tetap sama, hanya menggunakan finalTotal)
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Modal
              Center(
                child: Container(
                  height: 4,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Pilih Metode Pembayaran',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDarkGreen,
                ),
              ),
              const Divider(),
              // Daftar Pilihan E-Wallet
              _buildPaymentOption(
                context,
                'Gopay',
                Icons.account_balance_wallet,
                Colors.blue.shade800,
                finalTotal,
              ),
              _buildPaymentOption(
                context,
                'OVO Cash',
                Icons.payments,
                Colors.purple,
                finalTotal,
              ),
              _buildPaymentOption(
                context,
                'DANA',
                Icons.attach_money,
                Colors.blue.shade600,
                finalTotal,
              ),
              _buildPaymentOption(
                context,
                'LinkAja',
                Icons.credit_card,
                Colors.red.shade700,
                finalTotal,
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  // Widget Pembantu untuk Opsi Pembayaran di dalam Modal (DIUBAH)
  Widget _buildPaymentOption(
    BuildContext context,
    String name,
    IconData icon,
    Color color,
    double finalTotal,
  ) {
    return ListTile(
      leading: Icon(icon, color: color, size: 30),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey,
      ),
      onTap: () {
        Navigator.pop(context); // Tutup modal bottom sheet
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PaymentQrScreen(
              paymentMethod: name,
              productName:
                  'Total ${cartItems.length} Produk', // Perubahan: Nama produk jadi ringkasan
              totalAmount:
                  'Rp ${finalTotal.toStringAsFixed(0)}', // Total pembayaran
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final double subtotal = calculateProductsTotal();
    final double finalTotal = subtotal + shippingFee;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout Transaksi'),
        backgroundColor: AppColors.primaryDarkGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 📍 Informasi Alamat Pengiriman
                _buildSectionTitle(context, 'Alamat Pengiriman'),
                _buildAddressCard(),
                const SizedBox(height: 20),

                // 📦 Detail Produk (MENGGUNAKAN SEMUA ITEM)
                _buildSectionTitle(
                  context,
                  'Pesanan Anda (${cartItems.length} Item)',
                ),
                ...cartItems
                    .map((item) => _buildProductItem(context, item))
                    .toList(),
                const SizedBox(height: 20),

                // 🚚 Biaya Pengiriman
                _buildSectionTitle(context, 'Biaya Pengiriman'),
                _buildSummaryRow(
                  'Pengiriman Reguler',
                  'Rp ${shippingFee.toStringAsFixed(0)}',
                ),
                const SizedBox(height: 20),

                // 💰 Ringkasan Pembayaran
                _buildSectionTitle(context, 'Ringkasan Pembayaran'),
                _buildSummaryRow(
                  'Subtotal Produk',
                  'Rp ${subtotal.toStringAsFixed(0)}',
                ),
                _buildSummaryRow(
                  'Biaya Pengiriman',
                  'Rp ${shippingFee.toStringAsFixed(0)}',
                ),
                const Divider(),
                _buildSummaryRow(
                  'Total Akhir',
                  'Rp ${finalTotal.toStringAsFixed(0)}',
                  isTotal: true,
                ),
                const SizedBox(height: 100), // Ruang untuk tombol bawah
              ],
            ),
          ),

          // 🛒 Bottom Floating Bar (Tombol Bayar)
          _buildCheckoutButton(context, finalTotal),
        ],
      ),
    );
  }

  // Widget Pembantu: Judul Bagian (dipertahankan)
  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.primaryDarkGreen,
        ),
      ),
    );
  }

  // Widget Pembantu: Kartu Alamat (dipertahankan)
  Widget _buildAddressCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Home', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('Ahmad (0812-XXXX-XXXX)'),
            const Text(
              'Jl. Merdeka No. 45, Kel. Sukamaju, Kec. Jati, Jakarta Pusat',
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  'Ubah Alamat',
                  style: TextStyle(color: AppColors.accentGreen),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ WIDGET BARU: Detail Produk (Menerima CartItem)
  Widget _buildProductItem(BuildContext context, CartItem item) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.asset(
            item.imagePath,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          item.productName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${item.selectedWeight} x ${item.quantity}'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'Rp ${(item.price * item.quantity).toStringAsFixed(0)}',
              style: const TextStyle(
                color: AppColors.accentGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '(@Rp ${item.price.toStringAsFixed(0)})',
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Pembantu: Baris Ringkasan (dipertahankan)
  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? AppColors.primaryDarkGreen : Colors.black87,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? AppColors.accentGreen : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // Widget Pembantu: Tombol Checkout (DIUBAH untuk menggunakan finalTotal)
  Widget _buildCheckoutButton(BuildContext context, double finalTotal) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            // Aksi Utama: Tampilkan Modal Pembayaran E-Wallet
            _showPaymentMethodDialog(context, finalTotal);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accentGreen,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
          child: Text(
            'Bayar Sekarang (Rp ${finalTotal.toStringAsFixed(0)})',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
