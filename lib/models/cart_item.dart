import 'package:flutter/material.dart';

class CartItem {
  final String productName;
  final String selectedWeight;
  final double price;
  final String imagePath; // <<< TAMBAHAN BARU UNTUK FOTO
  int quantity;

  CartItem({
    required this.productName,
    required this.selectedWeight,
    required this.price,
    required this.imagePath, // <<< TAMBAHKAN DI CONSTRUCTOR
    this.quantity = 1,
  });

  // Metode copyWith
  CartItem copyWith({
    String? productName,
    String? selectedWeight,
    double? price,
    int? quantity,
    String? imagePath, // Tambah di copyWith
  }) {
    return CartItem(
      productName: productName ?? this.productName,
      selectedWeight: selectedWeight ?? this.selectedWeight,
      price: price ?? this.price,
      imagePath: imagePath ?? this.imagePath, // Gunakan imagePath
      quantity: quantity ?? this.quantity,
    );
  }
}
