import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../services/product_service.dart';
import '../widgets/product_image.dart';
import 'product_details_screen.dart';

// Enhancement 1: Show cart items and open the same details used by the shop.
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late Future<Cart?> _cart = context.read<CartProvider>().loadCart();

  void _openProduct(int id) {
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (context) {
        return _CartProductDetails(id: id);
      },
    ));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CartProvider>();
    return FutureBuilder<Cart?>(
      future: _cart,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Could not load your cart.'),
                TextButton(
                  onPressed: () => setState(() => _cart = provider.loadCart()),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final cart = snapshot.data;
        final products = provider
            .products(cart)
            .where((item) => provider.quantity(cart, item.id) > 0)
            .toList();
        if (products.isEmpty) {
          return const Center(child: Text('Your cart is empty.'));
        }

        final subtotal = products.fold<double>(
          0,
          (total, item) =>
              total + item.price * provider.quantity(cart, item.id),
        );
        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            for (final item in products)
              Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  onTap: () => _openProduct(item.id),
                  leading: SizedBox(
                    width: 56,
                    child: ProductImage(url: item.thumbnail),
                  ),
                  title: Text(item.title),
                  subtitle: Text(
                    '\$${item.price.toStringAsFixed(2)} each\n'
                    '${item.discountPercentage.toStringAsFixed(1)}% off',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Decrease quantity',
                        onPressed: () => provider.changeQuantity(item.id, -1),
                        icon: const Icon(Icons.remove),
                      ),
                      Text('${provider.quantity(cart, item.id)}'),
                      IconButton(
                        tooltip: 'Increase quantity',
                        onPressed: () => provider.changeQuantity(item.id, 1),
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                ),
              ),
            ListTile(
              title: const Text('Subtotal'),
              trailing: Text('\$${subtotal.toStringAsFixed(2)}'),
            ),
            FilledButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Demo order'),
                  content: Text(
                    'Cart subtotal: \$${subtotal.toStringAsFixed(2)}. '
                    'This activity uses a simulated cart.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              ),
              child: const Text('Confirm Order'),
            ),
          ],
        );
      },
    );
  }
}

class _CartProductDetails extends StatefulWidget {
  const _CartProductDetails({required this.id});

  final int id;

  @override
  State<_CartProductDetails> createState() => _CartProductDetailsState();
}

class _CartProductDetailsState extends State<_CartProductDetails> {
  late final Future<Product> _product = ProductService().getById(widget.id);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Product>(
      future: _product,
      builder: (context, snapshot) {
        final product = snapshot.data;
        if (product != null) return ProductDetailsScreen(product: product);

        return Scaffold(
          appBar: AppBar(title: const Text('Product details')),
          body: Center(
            child: snapshot.hasError
                ? const Text('Could not load product details.')
                : const CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}
