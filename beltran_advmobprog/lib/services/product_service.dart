import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants.dart';
import '../models/product.dart';

class ProductService {
  Future<Product> getById(int id) async {
    final data = await _get(Uri.parse('$host/products/$id'));
    return Product.fromJson(data);
  }

  Future<List<Product>> getAllProducts() async {
    final uri =
        Uri.parse('$host/products').replace(queryParameters: {'limit': '0'});
    final data = await _get(uri);
    final products = data['products'] as List<dynamic>;
    return products
        .map((json) => Product.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<Map<String, dynamic>> _get(Uri uri) async {
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw http.ClientException(
          'Product request failed (${response.statusCode})', uri);
    }

    return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
  }
}
