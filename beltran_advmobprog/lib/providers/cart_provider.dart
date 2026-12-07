import 'package:flutter/foundation.dart';

import '../models/cart.dart';
import '../services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  static const userId = 5;
  final _service = CartService();
  final _addedProducts = <int, CartProduct>{};
  final _quantityChanges = <int, int>{};

  Future<Cart?> loadCart() async =>
      (await _service.getByUserId(userId)).firstOrNull;

  Iterable<CartProduct> products(Cart? cart) => {
        for (final item in cart?.products ?? const <CartProduct>[])
          item.id: item,
        ..._addedProducts,
      }.values;

  int quantity(Cart? cart, int productId) {
    final original =
        cart?.products.where((item) => item.id == productId).firstOrNull;
    return (original?.quantity ?? 0) + (_quantityChanges[productId] ?? 0);
  }

  void changeQuantity(int productId, int change) {
    _quantityChanges.update(productId, (value) => value + change,
        ifAbsent: () => change);
    notifyListeners();
  }

  // Enhancement 3: Keep successful simulated additions for this app session.
  Future<void> addProduct(int productId) async {
    final cart = await _service.addToCart(
      userId: userId,
      productId: productId,
      quantity: 1,
    );
    final item = cart.products.singleWhere((item) => item.id == productId);
    _addedProducts[productId] = item;
    changeQuantity(productId, item.quantity);
  }
}
