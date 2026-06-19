import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

class ProductDetailScreen extends StatelessWidget {
  final String productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) =>
      const PlaceholderScreen(title: 'Product', icon: Icons.checkroom);
}
