import 'dart:collection';
import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/model/cart_item.dart';
import 'package:flutter_application_1/model/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  UnmodifiableListView<CartItem> get items => UnmodifiableListView(_items);

  int get totalItems => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount {
    var total = 0.0;
    for (final item in _items) {
      total += item.price * item.quantity;
    }
    return total;
  }

  void addItem({
    required String id,
    required String title,
    required double price,
  }) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(id: id, title: title, price: price));
    }
    notifyListeners();
  }

  void addProduct(Product product) {
    addItem(
      id: product.id,
      title: product.name,
      price: product.price,
    );
  }

  void incrementQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}