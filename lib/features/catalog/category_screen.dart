import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/product_grid.dart';
import '../../providers/product_provider.dart';
import 'widgets/sort_sheet.dart';

class CategoryScreen extends StatefulWidget {
  final String categoryId;
  const CategoryScreen({super.key, required this.categoryId});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  ProductSort _sort = ProductSort.popular;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final category = provider.categoryById(widget.categoryId);
    final products =
        provider.query(categoryId: widget.categoryId, sort: _sort);

    return Scaffold(
      appBar: AppBar(
        title: Text(category?.name ?? 'Category'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/search'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 8, 4),
            child: Row(
              children: [
                Text('${products.length} items',
                    style: const TextStyle(color: AppColors.textMuted)),
                const Spacer(),
                TextButton.icon(
                  icon: const Icon(Icons.swap_vert, size: 20),
                  label: Text(kSortLabels[_sort]!),
                  onPressed: () async {
                    final selected = await showSortSheet(context, _sort);
                    if (selected != null) setState(() => _sort = selected);
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: products.isEmpty
                ? const EmptyState(
                    icon: Icons.inventory_2_outlined,
                    title: 'No products',
                    message: 'This category has no items yet.',
                  )
                : ProductGrid(products: products),
          ),
        ],
      ),
    );
  }
}
