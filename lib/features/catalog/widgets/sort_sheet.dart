import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../providers/product_provider.dart';

const Map<ProductSort, String> kSortLabels = {
  ProductSort.popular: 'Popularity',
  ProductSort.priceLowHigh: 'Price: Low to High',
  ProductSort.priceHighLow: 'Price: High to Low',
  ProductSort.newest: 'Newest First',
};

Future<ProductSort?> showSortSheet(BuildContext context, ProductSort current) {
  return showModalBottomSheet<ProductSort>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Sort By',
                  style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            ),
            for (final entry in kSortLabels.entries)
              RadioListTile<ProductSort>(
                value: entry.key,
                groupValue: current,
                activeColor: AppColors.primary,
                title: Text(entry.value),
                onChanged: (v) => Navigator.of(context).pop(v),
              ),
            const SizedBox(height: 8),
          ],
        ),
      );
    },
  );
}
