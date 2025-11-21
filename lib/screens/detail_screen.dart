import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import 'transaction_screen.dart';
import '../providers/cart_provider.dart';
import '../models/cart_item.dart';

// --- DATA VARIASI PRODUK UTAMA ---
final Map<String, double> productVariations = {
  '450gr - 500gr': 13500.0,
  '950gr - 1000gr': 24500.0,
  '1.5kg': 35000.0,
};

final List<String> variationKeys = productVariations.keys.toList();

// --- ✅ DATA DUMMY PRODUK LAINNYA ✅ ---
// Pastikan path gambar ini sesuai dengan folder 'assets/images' Anda
final List<Map<String, dynamic>> otherProducts = [
  {
    'name': 'Apel Premium',
    'image': 'assets/images/apel-premium.png', // Ganti dengan path gambar Anda
    'price': 15000.0,
  },
  {
    'name': 'Mangga',
    'image': 'assets/images/mangga.png', // Ganti dengan path gambar Anda
    'price': 22000.0,
  },
  {
    'name': 'Leci ',
    'image': 'assets/images/leci.png', // Ganti dengan path gambar Anda
    'price': 18000.0,
  },
  {
    'name': 'Anggur Merah',
    'image': 'assets/images/anggur-ungu.png', // Contoh data dummy lain
    'price': 45000.0,
  },
  {
    'name': 'Alpukat ',
    'image': 'assets/images/alpukat.png', // Contoh data dummy lain
    'price': 12000.0,
  },
];
// ---------------------------------

class DetailScreen extends StatefulWidget {
  // ... (Properti kelas DetailScreen tidak berubah)
  final String productName;
  final String imagePath;
  final int index;

  const DetailScreen({
    required this.productName,
    required this.imagePath,
    required this.index,
    super.key,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // ... (State dan initState tidak berubah)
  String _selectedWeight = variationKeys.first;
  late double _selectedPrice;

  @override
  void initState() {
    super.initState();
    _selectedPrice = productVariations[_selectedWeight]!;
  }

  String _formatPrice(double price) {
    return 'Rp ${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }

  Widget _buildChip(String label) {
    // ... (Logika _buildChip tidak berubah)
    bool isSelected = _selectedWeight == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedWeight = label;
          _selectedPrice = productVariations[label]!;
        });
      },
      child: Chip(
        label: Text(label),
        backgroundColor: isSelected
            ? AppColors.accentGreen
            : Colors.grey.shade200,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: isSelected
              ? BorderSide.none
              : BorderSide(color: Colors.grey.shade400),
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    // ... (Logika _buildBottomBar tidak berubah)
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(
              width: 50,
              height: 50,
              child: IconButton(
                icon: const Icon(
                  Icons.shopping_cart_outlined,
                  color: AppColors.primaryDarkGreen,
                  size: 28,
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/cart');
                },
              ),
            ),
            TextButton(
              onPressed: () {
                final cartProvider = Provider.of<CartProvider>(
                  context,
                  listen: false,
                );
                final newItem = CartItem(
                  productName: widget.productName,
                  imagePath: widget.imagePath,
                  selectedWeight: _selectedWeight,
                  price: _selectedPrice,
                  quantity: 1,
                );
                cartProvider.addItem(newItem);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${widget.productName} ($_selectedWeight) ditambahkan ke keranjang.',
                    ),
                    backgroundColor: AppColors.accentGreen,
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.primaryDarkGreen,
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.add, color: AppColors.primaryDarkGreen),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8.0,
                  horizontal: 10.0,
                ),
                child: ElevatedButton(
                  onPressed: () {
                    final singleCartItem = CartItem(
                      productName: widget.productName,
                      imagePath: widget.imagePath,
                      selectedWeight: _selectedWeight,
                      price: _selectedPrice,
                      quantity: 1,
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            TransactionScreen(cartItems: [singleCartItem]),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: const Text(
                    'Beli Sekarang',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ WIDGET KARTU PRODUK LAINNYA (Menggunakan Data Dummy)
  Widget _buildOtherProductCard(
    BuildContext context,
    Map<String, dynamic> product,
  ) {
    return GestureDetector(
      onTap: () {
        // Navigasi ke DetailScreen produk yang diklik
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              productName: product['name'],
              imagePath: product['image'],
              index: 0, // index dummy
            ),
          ),
        );
      },
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
              child: Image.asset(
                product['image'],
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 100,
                    color: Colors.grey.shade200,
                    child: const Center(child: Icon(Icons.error_outline)),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatPrice(product['price']),
                    style: const TextStyle(
                      color: AppColors.accentGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ WIDGET DAFTAR PRODUK LAINNYA (Menggunakan Data Dummy)
  Widget _buildOtherProducts(BuildContext context) {
    // Jika data dummy kosong, kita bisa menyembunyikan bagian ini
    if (otherProducts.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: Text(
            'Rekomendasi Produk Lain',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDarkGreen,
            ),
          ),
        ),
        SizedBox(
          height: 180,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            scrollDirection: Axis.horizontal,
            itemCount: otherProducts.length,
            itemBuilder: (context, index) {
              return _buildOtherProductCard(context, otherProducts[index]);
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // ... (Logika build tidak berubah)
    final double minPrice = productVariations.values.reduce(
      (a, b) => a < b ? a : b,
    );
    final double maxPrice = productVariations.values.reduce(
      (a, b) => a > b ? a : b,
    );

    final String priceRangeDisplay =
        '${_formatPrice(minPrice)} - ${_formatPrice(maxPrice)}';

    final String description =
        'Buah ${widget.productName} ini adalah pilihan premium yang segar dan sehat, langsung dari petani terbaik. Ideal untuk camilan sehat atau bahan baku jus.';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.productName),
        backgroundColor: AppColors.primaryDarkGreen,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ... (Detail Produk Utama) ...
                Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.white,
                  child: Image.asset(widget.imagePath, fit: BoxFit.contain),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _formatPrice(_selectedPrice),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDarkGreen,
                        ),
                      ),
                      Text(
                        'Range Harga: $priceRangeDisplay',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          Text(
                            ' 4.${widget.index + 5} | ${600 + widget.index * 10} Terjual',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            widget.productName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      const Text(
                        'Deskripsi Produk',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(description),
                      const SizedBox(height: 24),
                      const Text(
                        'Pilih Variasi',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8.0,
                        children: variationKeys.map((label) {
                          return _buildChip(label);
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),

                // 🚀 Integrasi Daftar Produk Lainnya dari Data Dummy
                _buildOtherProducts(context),

                const SizedBox(height: 100), // Ruang untuk Bottom Bar
              ],
            ),
          ),
          // 🛍️ Bottom Floating Bar 🛍️
          _buildBottomBar(context),
        ],
      ),
    );
  }
}
