// Lokasi file: lib/providers/cart_provider.dart

import 'package:flutter/foundation.dart';
import '../models/product.dart'; // Import model produk

class CartProvider extends ChangeNotifier {
  // State: List item/produk yang sudah masuk ke keranjang
  final List<Product> _itemsInCart = [];

  // Getter untuk mendapatkan list item (read-only)
  List<Product> get itemsInCart => _itemsInCart;

  // Getter untuk mendapatkan jumlah total item di keranjang.
  // Ini yang akan ditampilkan di AppBar.
  int get totalItems => _itemsInCart.length;

  // Fungsi untuk menambahkan item ke keranjang
  void addItem(Product product) {
    _itemsInCart.add(product);
    // PENTING: Beri tahu semua widget yang mendengarkan bahwa state telah berubah
    notifyListeners();
  }

  // Fungsi untuk menghapus item (Opsional)
  void removeItem(Product product) {
    _itemsInCart.remove(product);
    notifyListeners();
  }

  // Fungsi untuk menghitung total harga (Opsional)
  double get totalPrice {
    double total = 0.0;
    for (var item in _itemsInCart) {
      total += item.price;
    }
    return total;
  }
}