import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com';

  static const List<String> categories = [
    'beauty',
    'skin-care',
    'fragrances',
    'mens-shirts',
    'mens-shoes',
    'mens-watches',
    'womens-bags',
    'womens-dresses',
    'womens-jewellery',
    'womens-shoes',
    'sunglasses',
    'tops',
  ];

  Future<List<Product>> fetchProducts() async {
    final results = await Future.wait(
      categories.map((category) async {
        final response = await http.get(
          Uri.parse('$baseUrl/products/category/$category'),
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final List products = data['products'];

          return products.map((item) => Product.fromJson(item)).toList();
        } else {
          throw Exception('Failed to load $category products');
        }
      }),
    );

    return results.expand((products) => products).toList();
  }

  Future<Product> fetchProductById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/products/$id'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Product.fromJson(data);
    } else {
      throw Exception('Failed to load product details');
    }
  }
}
