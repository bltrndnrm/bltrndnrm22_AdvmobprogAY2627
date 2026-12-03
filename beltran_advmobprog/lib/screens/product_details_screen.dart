import 'package:flutter/material.dart';

import '../models/product.dart';
import '../widgets/product_image.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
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
