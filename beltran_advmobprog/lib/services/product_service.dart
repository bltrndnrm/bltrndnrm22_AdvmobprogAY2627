import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants.dart';
import '../models/product.dart';

class ProductService {
  Future<List<Product>> getAllProducts() async {
    final uri =
        Uri.parse('$host/products').replace(queryParameters: {'limit': '0'});
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw http.ClientException(
          'Product request failed (${response.statusCode})', uri);
    }

    final data =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final products = data['products'] as List<dynamic>;
    return products
        .map((json) => Product.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
