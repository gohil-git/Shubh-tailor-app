import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/empty_state.dart';
import '../../core/widgets/product_grid.dart';
import '../../providers/cart_provider.dart';
import '../../providers/wishlist_provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final products = wishlist.products;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
        actions: [
          if (products.isNotEmpty)
            TextButton(
              onPressed: () {
                final cart = context.read<CartProvider>();
                for (final p in products) {
                  if (p.inStock && p.sizes.isEmpty && p.colors.isEmpty) {
                    cart.add(p);
                  }
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Free-size items added to cart')),
                );
              },
              child: const Text('Add all'),
            ),
        ],
      ),
      body: products.isEmpty
          ? EmptyState(
              icon: Icons.favorite_border,
              title: 'Your wishlist is empty',
              message: 'Tap the heart on any product to save it here.',
              action: ElevatedButton(
                onPressed: () => context.go('/shop'),
                child: const Text('Start Shopping'),
              ),
            )
          : ProductGrid(products: products),
    );
  }
}
