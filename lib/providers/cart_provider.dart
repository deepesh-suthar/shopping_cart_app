import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<Product, int> _cart = {};

  Map<Product, int> get cart => _cart;

  void addToCart(Product product) {
    if (_cart.containsKey(product)) {
      _cart[product] = _cart[product]! + 1;
    } else {
      _cart[product] = 1;
    }
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _cart.remove(product);
    notifyListeners();
  }

  void increaseQty(Product product) {
    _cart[product] = _cart[product]! + 1;
    notifyListeners();
  }

  void decreaseQty(Product product) {
    if (_cart[product] == 1) {
      _cart.remove(product);
    } else {
      _cart[product] = _cart[product]! - 1;
    }
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    _cart.forEach((product, qty) {
      total += product.price * qty;
    });
    return total;
  }

  int get totalItems {
    return _cart.values.fold(0, (sum, qty) => sum + qty);
  }
}