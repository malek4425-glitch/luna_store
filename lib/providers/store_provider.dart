import 'package:flutter/foundation.dart';

import '../models/product.dart';

class StoreProvider extends ChangeNotifier {
  final List<Product> _favoriteProducts = [];
  final List<Product> _cartProducts = [];

  List<Product> get favoriteProducts => List.unmodifiable(_favoriteProducts);

  List<Product> get cartProducts => List.unmodifiable(_cartProducts);

  bool isFavorite(Product product) {
    return _favoriteProducts.any((item) => item.id == product.id);
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      _favoriteProducts.removeWhere((item) => item.id == product.id);
    } else {
      _favoriteProducts.add(product);
    }

    notifyListeners();
  }

  void addToCart(Product product) {
    _cartProducts.add(product);
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _cartProducts.removeWhere((item) => item.id == product.id);

    notifyListeners();
  }
}
