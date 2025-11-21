import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../providers/cart_provider.dart';
import '../models/cart_item.dart';
import 'transaction_screen.dart';
// import 'detail_screen.dart'; // DetailScreen tidak diperlukan di sini

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Widget _buildCartItemCard(
    BuildContext context,
    CartItem item,
    CartProvider cartProvider,
  ) {
    // --- (Kode _buildCartItemCard Anda, dipertahankan sama) ---
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar Produk
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset(
              item.imagePath,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Jika gagal load, tampilkan kotak abu-abu dengan ikon error
                return Container(
                  width: 70,
                  height: 70,
                  color: Colors.red.shade100,
                  child: const Icon(Icons.error_outline, color: Colors.red),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          // Detail Produk & Kontrol
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  // Ubah format harga di sini jika diperlukan
                  'Rp ${item.price.toStringAsFixed(0)} / ${item.selectedWeight}',
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                // Kontrol Kuantitas
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total: Rp ${(item.price * item.quantity).toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        // Tombol Hapus (Sementara Menghapus Semua)
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            cartProvider.removeItem(item);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Widget: Bottom Checkout Bar YANG SUDAH DIPERBAIKI ---
  Widget _buildBottomCheckoutBar(
    BuildContext context,
    double totalHarga,
    List<CartItem> cartItems, // Menerima item keranjang
  ) {
    // Hanya perlu memastikan keranjang tidak kosong
    bool isCartEmpty = cartItems.isEmpty;

    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Pembayaran',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                Text(
                  'Rp ${totalHarga.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDarkGreen,
                  ),
                ),
              ],
            ),
            // Tombol Checkout / Beli Sekarang
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: !isCartEmpty
                    ? () {
                        // ✅ IMPLEMENTASI NAVIGASI KE TRANSACTION SCREEN DENGAN SEMUA ITEM ✅
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TransactionScreen(
                              // Mengirim SEMUA item keranjang
                              cartItems: cartItems,
                            ),
                          ),
                        );
                      }
                    : null, // Disabled jika keranjang kosong
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accentGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  !isCartEmpty
                      ? 'Checkout (${cartItems.length} Item)'
                      : 'Keranjang Kosong',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widget Build Utama ---
  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        final cartItems = cartProvider.items;
        final totalHarga = cartProvider.cartTotal;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Keranjang Belanja'),
            backgroundColor: AppColors.primaryDarkGreen,
            foregroundColor: Colors.white,
          ),
          body: cartItems.isEmpty
              ? const Center(
                  child: Text(
                    'Keranjang Anda masih kosong!',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
              : Stack(
                  children: [
                    // Daftar Item
                    ListView.builder(
                      padding: const EdgeInsets.only(bottom: 120),
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final item = cartItems[index];
                        return _buildCartItemCard(context, item, cartProvider);
                      },
                    ),
                    // Bottom Bar Checkout
                    _buildBottomCheckoutBar(context, totalHarga, cartItems),
                  ],
                ),
        );
      },
    );
  }
}
