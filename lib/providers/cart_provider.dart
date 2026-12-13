import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/product_model.dart';

class CartProvider with ChangeNotifier {
  // State privat: daftar item di keranjang
  final List<Product> _items = [];

  // Getter untuk membaca data dari luar
  List<Product> get items => _items;

  // Tambah produk ke keranjang
  void addToCart(Product product) {
    _items.add(product);
    notifyListeners(); // kirim sinyal ke seluruh UI
  }

  // Hapus produk dari keranjang
  void removeFromCart(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  // Total harga belanja
  double get totalPrice => _items.fold(0, (sum, item) => sum + item.price);
}