import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/product_grid.dart';
import '../../providers/product_provider.dart';
import '../catalog/widgets/sort_sheet.dart';
import 'widgets/filter_sheet.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  String _query = '';
  ProductSort _sort = ProductSort.popular;
  ProductFilter? _filter;

  static const _popular = [
    'Saree',
    'Lehenga',
    'Kurti',
    'Silk',
    'Wedding',
    'Cotton',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _setQuery(String value) {
    _controller.text = value;
    _controller.selection =
        TextSelection.collapsed(offset: value.length);
    setState(() => _query = value);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final ceiling = (provider.maxPrice / 1000).ceil() * 1000;
    final filter = _filter ?? ProductFilter(maxPrice: ceiling.toDouble());

    final results = provider.query(
      search: _query,
      categoryId: filter.categoryId,
      minPrice: filter.minPrice,
      maxPrice: filter.maxPrice,
      minRating: filter.minRating,
      inStockOnly: filter.inStockOnly,
      sort: _sort,
    );

    final showResults = _query.trim().isNotEmpty || filter.isActive;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: TextField(
          controller: _controller,
          focusNode: _focus,
          textInputAction: TextInputAction.search,
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            hintText: 'Search for products…',
            filled: false,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            suffixIcon: _query.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => _setQuery(''),
                  )
                : null,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 4),
            child: Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    icon: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Icon(Icons.tune, size: 20),
                        if (filter.isActive)
                          Positioned(
                            right: -4,
                            top: -4,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                    label: const Text('Filter'),
                    onPressed: () async {
                      final result = await showFilterSheet(
                        context,
                        current: filter,
                        priceCeiling: ceiling.toDouble(),
                        categories: provider.categories,
                      );
                      if (result != null) setState(() => _filter = result);
                    },
                  ),
                ),
                Container(width: 1, height: 24, color: const Color(0xFFE0E0E0)),
                Expanded(
                  child: TextButton.icon(
                    icon: const Icon(Icons.swap_vert, size: 20),
                    label: Text(kSortLabels[_sort]!),
                    onPressed: () async {
                      final selected = await showSortSheet(context, _sort);
                      if (selected != null) setState(() => _sort = selected);
                    },
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: showResults
                ? (results.isEmpty
                    ? const EmptyState(
                        icon: Icons.search_off,
                        title: 'No results',
                        message: 'Try a different search or adjust filters.',
                      )
                    : Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text('${results.length} results',
                                  style: const TextStyle(
                                      color: AppColors.textMuted)),
                            ),
                          ),
                          Expanded(child: ProductGrid(products: results)),
                        ],
                      ))
                : _suggestions(),
          ),
        ],
      ),
    );
  }

  Widget _suggestions() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Popular Searches',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _popular
              .map((t) => ActionChip(
                    label: Text(t),
                    onPressed: () => _setQuery(t),
                  ))
              .toList(),
        ),
      ],
    );
  }
}
