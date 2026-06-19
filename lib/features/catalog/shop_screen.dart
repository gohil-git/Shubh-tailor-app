import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/product_grid.dart';
import '../../providers/product_provider.dart';
import 'widgets/sort_sheet.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  String? _categoryId;
  ProductSort _sort = ProductSort.popular;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final categories = provider.categories;
    final products = provider.query(categoryId: _categoryId, sort: _sort);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/search'),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                  child: ChoiceChip(
                    label: const Text('All'),
                    selected: _categoryId == null,
                    labelStyle: TextStyle(
                      color: _categoryId == null
                          ? Colors.white
                          : AppColors.textDark,
                    ),
                    onSelected: (_) => setState(() => _categoryId = null),
                  ),
                ),
                for (final c in categories)
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    child: ChoiceChip(
                      label: Text(c.name),
                      selected: _categoryId == c.id,
                      labelStyle: TextStyle(
                        color: _categoryId == c.id
                            ? Colors.white
                            : AppColors.textDark,
                      ),
                      onSelected: (_) => setState(() => _categoryId = c.id),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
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
                    message: 'Nothing here yet. Check another category.',
                  )
                : ProductGrid(products: products),
          ),
        ],
      ),
    );
  }
}
