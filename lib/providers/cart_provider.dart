import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  // 🍎 FUNGSI: Menambahkan Item
  void addItem(CartItem item) {
    // Logika untuk mengecek apakah item sudah ada (opsional)
    final existingItemIndex = _items.indexWhere(
      (i) =>
          i.productName == item.productName &&
          i.selectedWeight == item.selectedWeight,
    );

    if (existingItemIndex >= 0) {
      _items[existingItemIndex].quantity += 1;
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  // ➖ FUNGSI: Menghapus Item
  void removeItem(CartItem item) {
    _items.remove(item);
    notifyListeners();
  }

  // 💰 FUNGSI: Menghitung Total Harga
  double get cartTotal {
    double total = 0.0;
    for (var item in _items) {
      total += item.price * item.quantity;
    }
    return total;
  }
}
