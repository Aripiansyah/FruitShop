import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'detail_screen.dart'; // Pastikan DetailScreen sudah ada

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  // ✅ STATE UNTUK KATEGORI TERPILIH
  String _selectedCategory = 'Semua';

  // --- DATA LISTS ---
  final List<String> fruitNames = const [
    'Alpukat',
    'Anggur hijau',
    'Anggur ungu',
    'Apel Merah',
    'Apel Hijau',
    'Arben',
    'Beri Campur',
    'Delima',
    'Jeruk',
    'Kiwi',
    'Leci',
    'Mangga',
    'Melon',
    'Naga Merah',
    'Naga Putih',
    'Nanas',
    'Pir',
    'Pisang',
    'Strowberi',
  ];

  final List<String> premiumFruits = const [
    'Apel Premium',
    'Stroberi Premium',
    'Nanas Premium',
  ];

  final List<String> categories = const [
    'Semua',
    'Promo Hari Ini',
    'Sayuran Segar',
    'Buah Import',
    'Organik',
  ];

  final Map<String, String> fruitPathMap = const {
    'Alpukat': 'assets/images/alpukat.png',
    'Anggur hijau': 'assets/images/anggur-hijau.png',
    'Anggur ungu': 'assets/images/anggur-ungu.png',
    'Apel Merah': 'assets/images/apel-merah.png',
    'Apel Hijau': 'assets/images/apel-hijau.png',
    'Arben': 'assets/images/arben.png',
    'Beri Campur': 'assets/images/beri.png',
    'Delima': 'assets/images/delima.png',
    'Jeruk': 'assets/images/jeruk.png',
    'Kiwi': 'assets/images/kiwi.png',
    'Leci': 'assets/images/leci.png',
    'Mangga': 'assets/images/mangga.png',
    'Melon': 'assets/images/melon.png',
    'Naga Merah': 'assets/images/naga-merah.png',
    'Naga Putih': 'assets/images/naga-putih.png',
    'Nanas': 'assets/images/nanas.png',
    'Pir': 'assets/images/pir.png',
    'Pisang': 'assets/images/pisang.png',
    'Strowberi': 'assets/images/strowberi.png',
    'Apel Premium': 'assets/images/apel-premium.png',
    'Stroberi Premium': 'assets/images/strowberi-premium.png',
    'Nanas Premium': 'assets/images/nanas-premium.png',
    'Banner Promo 1': 'assets/images/promo.jpeg',
    'Banner Promo 2': 'assets/images/promo.jpeg', // Dummy path kedua
  };
  // --- END DATA LISTS ---

  String getImagePathByName(String name) {
    return fruitPathMap[name] ?? 'assets/images/promo.jpeg';
  }

  // ✅ LOGIKA FILTER PRODUK
  List<String> getFilteredFruitNames() {
    if (_selectedCategory == 'Semua') {
      return fruitNames;
    }

    if (_selectedCategory == 'Promo Hari Ini') {
      return ['Alpukat', 'Anggur ungu', 'Apel Merah', 'Nanas'];
    } else if (_selectedCategory == 'Buah Import') {
      return ['Kiwi', 'Delima', 'Leci', 'Anggur hijau'];
    } else if (_selectedCategory == 'Sayuran Segar') {
      return ['Pir', 'Apel Hijau']; // Dummy data sayuran
    } else if (_selectedCategory == 'Organik') {
      return ['Beri Campur', 'Pisang', 'Mangga']; // Dummy data organik
    }

    return [];
  }

  @override
  Widget build(BuildContext context) {
    final List<String> filteredFruits = getFilteredFruitNames();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 📢 BANNER PROMO CAROUSEL 📢
          const SizedBox(height: 10),
          _buildPromoBanner(),
          const SizedBox(height: 15),

          // 🏷️ KATEGORI CEPAT (FUNGSI FILTER DISINI) 🏷️
          _buildQuickCategories(),
          const SizedBox(height: 15),
          const Divider(height: 1, thickness: 1, color: Colors.grey),
          const SizedBox(height: 15),

          // Header Premium
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10.0),
            child: Text(
              "⭐ Buah Premium",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDarkGreen,
              ),
            ),
          ),

          // 🍎 SCROLL HORIZONTAL (BUAH PREMIUM) 🍎
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: premiumFruits.length,
              itemBuilder: (context, index) {
                final fruitName = premiumFruits[index];
                return PremiumFruitCard(
                  title: premiumFruits[index],
                  imagePath: getImagePathByName(fruitName),
                );
              },
            ),
          ),

          const Divider(height: 30, thickness: 1), // Garis pemisah
          // Header Produk Populer/Filter
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Text(
              "🍎 Produk (${_selectedCategory})",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryDarkGreen,
              ),
            ),
          ),

          // GRID PRODUK REGULER (MENGGUNAKAN LIST YANG SUDAH DIFILTER)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 10.0,
              childAspectRatio: 0.65,
            ),
            itemCount: filteredFruits.length,
            itemBuilder: (context, index) {
              final fruitName = filteredFruits[index];
              return ProductCard(
                index: index,
                productName: fruitName,
                imagePath: getImagePathByName(fruitName),
              );
            },
          ),
        ],
      ),
    );
  }

  // --- Widget Pembantu (Methods) ---

  Widget _buildPromoBanner() {
    final List<String> banners = [
      getImagePathByName('Banner Promo 1'),
      getImagePathByName('Banner Promo 2'),
    ];

    return SizedBox(
      height: 140, // Tinggi banner
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: banners.length,
        itemBuilder: (context, index) {
          return Container(
            width: MediaQuery.of(context).size.width - 20,
            margin: EdgeInsets.only(
              right: index == banners.length - 1 ? 0 : 10,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 5),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                banners[index],
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          );
        },
      ),
    );
  }

  // ✅ Kategori Cepat (Dengan Fungsi onTap & setState)
  Widget _buildQuickCategories() {
    return SizedBox(
      height: 40, // Tinggi baris kategori
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final categoryName = categories[index];
          bool isSelected = categoryName == _selectedCategory;

          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: InkWell(
              onTap: () {
                // FUNGSI: Mengubah state dan me-rebuild GridView
                setState(() {
                  _selectedCategory = categoryName;
                });
              },
              child: Chip(
                label: Text(categoryName),
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : AppColors.primaryDarkGreen,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
                backgroundColor: isSelected
                    ? AppColors.accentGreen
                    : Colors.grey.shade100,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: isSelected
                        ? AppColors.accentGreen
                        : Colors.grey.shade300,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// =======================================================
// 2. PRODUCT CARD (REGULAR)
// =======================================================

class ProductCard extends StatelessWidget {
  final int index;
  final String productName;
  final String imagePath;

  const ProductCard({
    required this.index,
    required this.productName,
    required this.imagePath,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    bool isHot = index % 5 == 0;
    bool isNew = index % 7 == 0;

    return InkWell(
      onTap: () {
        // NAVIGASI ke DetailScreen saat kartu diklik
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              productName: productName,
              imagePath: imagePath,
              index: index,
            ),
          ),
        );
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(10),
                      ),
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),

                  // 💥 BADGE (Hot / New)
                  if (isHot)
                    Positioned(
                      top: 5,
                      left: 5,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.shade600,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Text(
                          '🔥 HOT',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                  else if (isNew)
                    Positioned(
                      top: 5,
                      left: 5,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade600,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Text(
                          '✨ NEW',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Detail Produk
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Rp 25.000/kg', // Dummy Price
                    style: TextStyle(
                      color: AppColors.accentGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 12),
                      Expanded(
                        child: Text(
                          ' 4.${index + 5} | Terjual 1${index}k',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =======================================================
// 3. PREMIUM FRUIT CARD
// =======================================================

class PremiumFruitCard extends StatelessWidget {
  final String title;
  final String imagePath;

  const PremiumFruitCard({
    required this.title,
    required this.imagePath,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              productName: title,
              imagePath: imagePath,
              index: 0,
            ),
          ),
        );
      },
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 10),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(10),
                      ),
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Text(
                      'Pilihan Terbaik',
                      style: TextStyle(
                        color: AppColors.accentGreen,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
