import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

class CategoryScreen extends StatelessWidget {
  final String categoryId;
  const CategoryScreen({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) =>
      const PlaceholderScreen(title: 'Category', icon: Icons.category);
}
