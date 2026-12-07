import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants.dart';
import '../models/cart.dart';

class CartService {
  Future<List<Cart>> getAllCarts() => _getCarts('/carts?limit=0');

  Future<Cart> getById(int cartId) async =>
      Cart.fromJson(await _request('/carts/$cartId'));

  // Enhancement 3: DummyJSON wraps the carts for one user in a list.
  Future<List<Cart>> getByUserId(int userId) =>
      _getCarts('/carts/user/$userId');

  Future<Cart> addToCart({
    required int userId,
    required int productId,
    required int quantity,
  }) async {
    final data = await _request('/carts/add', body: {
      'userId': userId,
      'products': [
        {'id': productId, 'quantity': quantity},
      ],
    });
    return Cart.fromJson(data);
  }

  Future<List<Cart>> _getCarts(String path) async {
    final data = await _request(path);
    return (data['carts'] as List<dynamic>)
        .map((item) => Cart.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Map<String, dynamic>> _request(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final uri = Uri.parse('$host$path');
    final request = body == null
        ? http.get(uri)
        : http.post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          );
    final response = await request.timeout(const Duration(seconds: 15));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
          'Cart request failed (${response.statusCode})', uri);
    }
    return jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
  }
}
