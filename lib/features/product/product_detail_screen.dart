import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/app_network_image.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/product_card.dart';
import '../../core/widgets/rating_stars.dart';
import '../../data/models/product.dart';
import '../../providers/cart_provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/wishlist_provider.dart';
import 'widgets/reviews_section.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final _pageController = PageController();
  int _imageIndex = 0;
  String? _size;
  String? _color;
  int _quantity = 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _addToCart(Product product) {
    if (product.sizes.isNotEmpty && _size == null) {
      _toast('Please select a size');
      return;
    }
    if (product.colors.isNotEmpty && _color == null) {
      _toast('Please select a colour');
      return;
    }
    context.read<CartProvider>().add(
          product,
          quantity: _quantity,
          size: _size ?? '',
          color: _color ?? '',
        );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Added to cart'),
        action: SnackBarAction(
          label: 'VIEW CART',
          textColor: Colors.white,
          onPressed: () => context.go('/cart'),
        ),
      ),
    );
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppColors.danger),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final product = provider.byId(widget.productId);

    if (product == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(
          icon: Icons.error_outline,
          title: 'Product not found',
          message: 'This item may no longer be available.',
        ),
      );
    }

    final wishlist = context.watch<WishlistProvider>();
    final isWished = wishlist.contains(product.id);
    final related = provider.related(product);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        actions: [
          IconButton(
            icon: Icon(isWished ? Icons.favorite : Icons.favorite_border,
                color: AppColors.primary),
            onPressed: () =>
                context.read<WishlistProvider>().toggle(product.id),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () => context.go('/cart'),
          ),
        ],
      ),
      body: ListView(
        children: [
          _gallery(product),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    RatingStars(rating: product.rating),
                    const SizedBox(width: 6),
                    Text('${product.rating}  (${product.reviewCount} reviews)',
                        style: const TextStyle(color: AppColors.textMuted)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(formatPrice(product.price),
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary)),
                    if (product.hasDiscount) ...[
                      const SizedBox(width: 10),
                      Text(formatPrice(product.originalPrice!),
                          style: const TextStyle(
                              fontSize: 16,
                              color: AppColors.textMuted,
                              decoration: TextDecoration.lineThrough)),
                      const SizedBox(width: 8),
                      Text('${product.discountPercent}% off',
                          style: const TextStyle(
                              color: AppColors.success,
                              fontWeight: FontWeight.w600)),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                _stockChip(product),
                if (product.fabric.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.texture,
                          size: 18, color: AppColors.textMuted),
                      const SizedBox(width: 6),
                      Text('Fabric: ${product.fabric}',
                          style: const TextStyle(color: AppColors.textMuted)),
                    ],
                  ),
                ],
                if (product.sizes.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  _selectorLabel('Select Size'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: product.sizes
                        .map((s) => ChoiceChip(
                              label: Text(s),
                              selected: _size == s,
                              labelStyle: TextStyle(
                                  color: _size == s
                                      ? Colors.white
                                      : AppColors.textDark),
                              onSelected: (_) => setState(() => _size = s),
                            ))
                        .toList(),
                  ),
                ],
                if (product.colors.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  _selectorLabel('Select Colour'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: product.colors
                        .map((c) => ChoiceChip(
                              label: Text(c),
                              selected: _color == c,
                              labelStyle: TextStyle(
                                  color: _color == c
                                      ? Colors.white
                                      : AppColors.textDark),
                              onSelected: (_) => setState(() => _color = c),
                            ))
                        .toList(),
                  ),
                ],
                const SizedBox(height: 20),
                _selectorLabel('Quantity'),
                const SizedBox(height: 8),
                _quantitySelector(),
                const SizedBox(height: 24),
                _selectorLabel('Description'),
                const SizedBox(height: 8),
                Text(product.description,
                    style: const TextStyle(
                        height: 1.5, color: AppColors.textDark)),
                const SizedBox(height: 24),
                ReviewsSection(product: product),
                if (related.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  _selectorLabel('You may also like'),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 280,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: related.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, i) => SizedBox(
                        width: 165,
                        child: ProductCard(product: related[i]),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.shopping_cart_outlined),
                  label: const Text('Add to Cart'),
                  onPressed:
                      product.inStock ? () => _addToCart(product) : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: product.inStock
                      ? () {
                          _addToCart(product);
                          context.go('/cart');
                        }
                      : null,
                  child: const Text('Buy Now'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _gallery(Product product) {
    return Column(
      children: [
        SizedBox(
          height: 380,
          child: PageView.builder(
            controller: _pageController,
            itemCount: product.images.length,
            onPageChanged: (i) => setState(() => _imageIndex = i),
            itemBuilder: (context, i) =>
                AppNetworkImage(url: product.images[i], fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            product.images.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _imageIndex == i ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: _imageIndex == i
                    ? AppColors.primary
                    : AppColors.primary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _stockChip(Product product) {
    final inStock = product.inStock;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: (inStock ? AppColors.success : AppColors.danger)
            .withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        inStock ? 'In Stock (${product.stock} left)' : 'Out of Stock',
        style: TextStyle(
          color: inStock ? AppColors.success : AppColors.danger,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _selectorLabel(String text) => Text(text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700));

  Widget _quantitySelector() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE0E0E0)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: _quantity > 1
                ? () => setState(() => _quantity--)
                : null,
          ),
          Text('$_quantity',
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w600)),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => setState(() => _quantity++),
          ),
        ],
      ),
    );
  }
}
