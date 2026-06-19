import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/category.dart';

class ProductFilter {
  final String? categoryId;
  final double minPrice;
  final double maxPrice;
  final double minRating;
  final bool inStockOnly;

  const ProductFilter({
    this.categoryId,
    this.minPrice = 0,
    required this.maxPrice,
    this.minRating = 0,
    this.inStockOnly = false,
  });

  ProductFilter copyWith({
    String? categoryId,
    bool clearCategory = false,
    double? minPrice,
    double? maxPrice,
    double? minRating,
    bool? inStockOnly,
  }) {
    return ProductFilter(
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      minRating: minRating ?? this.minRating,
      inStockOnly: inStockOnly ?? this.inStockOnly,
    );
  }

  bool get isActive =>
      categoryId != null || minRating > 0 || inStockOnly || minPrice > 0;
}

Future<ProductFilter?> showFilterSheet(
  BuildContext context, {
  required ProductFilter current,
  required double priceCeiling,
  required List<Category> categories,
}) {
  return showModalBottomSheet<ProductFilter>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => _FilterSheetBody(
      current: current,
      priceCeiling: priceCeiling,
      categories: categories,
    ),
  );
}

class _FilterSheetBody extends StatefulWidget {
  final ProductFilter current;
  final double priceCeiling;
  final List<Category> categories;

  const _FilterSheetBody({
    required this.current,
    required this.priceCeiling,
    required this.categories,
  });

  @override
  State<_FilterSheetBody> createState() => _FilterSheetBodyState();
}

class _FilterSheetBodyState extends State<_FilterSheetBody> {
  late RangeValues _price;
  late String? _categoryId;
  late double _minRating;
  late bool _inStockOnly;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.current.categoryId;
    _minRating = widget.current.minRating;
    _inStockOnly = widget.current.inStockOnly;
    _price = RangeValues(
      widget.current.minPrice,
      widget.current.maxPrice.clamp(0, widget.priceCeiling),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('Filters',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const Spacer(),
                TextButton(
                  onPressed: () => setState(() {
                    _categoryId = null;
                    _minRating = 0;
                    _inStockOnly = false;
                    _price = RangeValues(0, widget.priceCeiling);
                  }),
                  child: const Text('Reset'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Category',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('All'),
                  selected: _categoryId == null,
                  onSelected: (_) => setState(() => _categoryId = null),
                ),
                for (final c in widget.categories)
                  ChoiceChip(
                    label: Text(c.name),
                    selected: _categoryId == c.id,
                    onSelected: (_) => setState(() => _categoryId = c.id),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Price: ${formatPrice(_price.start)} - ${formatPrice(_price.end)}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            RangeSlider(
              values: _price,
              min: 0,
              max: widget.priceCeiling,
              divisions: 20,
              activeColor: AppColors.primary,
              labels: RangeLabels(
                formatPrice(_price.start),
                formatPrice(_price.end),
              ),
              onChanged: (v) => setState(() => _price = v),
            ),
            const SizedBox(height: 8),
            const Text('Minimum Rating',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [0.0, 3.0, 4.0, 4.5].map((r) {
                return ChoiceChip(
                  label: Text(r == 0 ? 'Any' : '$r+ ★'),
                  selected: _minRating == r,
                  onSelected: (_) => setState(() => _minRating = r),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: AppColors.primary,
              title: const Text('In stock only'),
              value: _inStockOnly,
              onChanged: (v) => setState(() => _inStockOnly = v),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(
                ProductFilter(
                  categoryId: _categoryId,
                  minPrice: _price.start,
                  maxPrice: _price.end,
                  minRating: _minRating,
                  inStockOnly: _inStockOnly,
                ),
              ),
              child: const Text('Apply Filters'),
            ),
          ],
        ),
      ),
    );
  }
}
