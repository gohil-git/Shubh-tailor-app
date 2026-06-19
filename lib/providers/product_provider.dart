import 'package:flutter/foundation.dart' hide Category;

import '../data/models/category.dart';
import '../data/models/product.dart';
import '../data/repositories/mock_data.dart';

enum ProductSort { popular, priceLowHigh, priceHighLow, newest }

class ProductProvider extends ChangeNotifier {
  final List<Product> _products = List.of(MockData.products);

  List<Product> get products => List.unmodifiable(_products);
  List<Category> get categories => MockData.categories;

  List<Product> get featured =>
      _products.where((p) => p.isFeatured).toList();

  Product? byId(String id) {
    for (final p in _products) {
      if (p.id == id) return p;
    }
    return null;
  }

  Category? categoryById(String id) {
    for (final c in categories) {
      if (c.id == id) return c;
    }
    return null;
  }

  List<Product> byCategory(String categoryId) =>
      _products.where((p) => p.categoryId == categoryId).toList();

  List<Product> related(Product product) => _products
      .where((p) => p.categoryId == product.categoryId && p.id != product.id)
      .take(6)
      .toList();

  /// Filtered + sorted query used by catalog and search screens.
  List<Product> query({
    String search = '',
    String? categoryId,
    double? minPrice,
    double? maxPrice,
    double minRating = 0,
    bool inStockOnly = false,
    ProductSort sort = ProductSort.popular,
  }) {
    final term = search.trim().toLowerCase();
    var result = _products.where((p) {
      if (categoryId != null && p.categoryId != categoryId) return false;
      if (minPrice != null && p.price < minPrice) return false;
      if (maxPrice != null && p.price > maxPrice) return false;
      if (p.rating < minRating) return false;
      if (inStockOnly && !p.inStock) return false;
      if (term.isNotEmpty) {
        final haystack =
            '${p.name} ${p.description} ${p.fabric} ${p.tags.join(' ')}'
                .toLowerCase();
        if (!haystack.contains(term)) return false;
      }
      return true;
    }).toList();

    switch (sort) {
      case ProductSort.priceLowHigh:
        result.sort((a, b) => a.price.compareTo(b.price));
        break;
      case ProductSort.priceHighLow:
        result.sort((a, b) => b.price.compareTo(a.price));
        break;
      case ProductSort.newest:
        result = result.reversed.toList();
        break;
      case ProductSort.popular:
        result.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }
    return result;
  }

  double get maxPrice =>
      _products.map((p) => p.price).fold<double>(0, (m, p) => p > m ? p : m);

  // --- Admin operations -----------------------------------------------------

  void addProduct(Product product) {
    _products.add(product);
    notifyListeners();
  }

  void updateProduct(Product product) {
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
      notifyListeners();
    }
  }

  void deleteProduct(String id) {
    _products.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}
