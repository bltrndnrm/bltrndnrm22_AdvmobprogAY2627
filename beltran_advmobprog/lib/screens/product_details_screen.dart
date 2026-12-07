import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../widgets/product_image.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool _adding = false;

  // Enhancement 3: Send the current product ID to the cart endpoint.
  Future<void> _addToCart() async {
    setState(() => _adding = true);
    var message = 'Added to cart.';
    try {
      await context.read<CartProvider>().addProduct(widget.product.id);
    } catch (_) {
      message = 'Could not add this product. Please try again.';
    }
    if (!mounted) return;
    setState(() => _adding = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Product details')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SizedBox(
              height: 260,
              child: Card(
                color: theme.colorScheme.secondaryContainer,
                child: ProductImage(
                    url: product.images.firstOrNull ?? product.thumbnail),
              ),
            ),
            const SizedBox(height: 16),
            Text(product.title, style: theme.textTheme.headlineSmall),
            Text('\$${product.price.toStringAsFixed(2)}',
                style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
                '${product.category} · ${product.rating.toStringAsFixed(1)} / 5 · ${product.stock} in stock'),
            const SizedBox(height: 16),
            Text(product.description),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _adding ? null : _addToCart,
              icon: const Icon(Icons.add_shopping_cart),
              label: Text(_adding ? 'Adding...' : 'Add to cart'),
            ),
            if (product.reviews.isNotEmpty) ...[
              const SizedBox(height: 24),
              Text('Reviews', style: theme.textTheme.titleLarge),
              for (final review in product.reviews)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading:
                      const CircleAvatar(child: Icon(Icons.person_outline)),
                  title: Text(review.reviewerName),
                  subtitle: Text('${review.rating}/5 · ${review.comment}'),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
