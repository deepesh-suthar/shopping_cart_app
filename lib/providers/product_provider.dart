import 'package:flutter/material.dart';
import 'package:shopping_cart_app/models/product.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _products = [
    Product(id: 1, name: "LED TV", price: 55000, image: 'assets/LED TV.jpg'),
    Product(id: 2, name: 'Ceiling Fan', price: 3500, image: 'assets/fan.jpg'),
    Product(id: 3, name: 'Juicer Mixer ', price: 6000, image: 'assets/Mixer.jpg'),
    Product(id: 4, name: 'Air Conditioner', price: 15000, image: 'assets/AC.jpg'),
    Product(id: 5, name: 'Smart Phone', price: 100000, image: 'assets/mobile.png'),
  ];

  String _search = '';

  List<Product> get products {
    if (_search.isEmpty) {
      return _products;
    }
    return _products.where((product) {
      return product.name.toLowerCase().contains(_search.toLowerCase());
    }).toList();
  }
  void searchProduct(String value) {
    _search = value;
    notifyListeners();
  }
}