import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/models/cart_item.dart';
import '../data/models/product.dart';
import '../data/repositories/mock_data.dart';

class CartProvider extends ChangeNotifier {
  static const _storageKey = 'cart_items_v1';

  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  bool get isEmpty => _items.isEmpty;

  int get count => _items.values.fold(0, (sum, i) => sum + i.quantity);

  double get subtotal => _items.values.fold(0, (sum, i) => sum + i.total);

  double get shipping => isEmpty || subtotal >= 2000 ? 0 : 99;

  double get total => subtotal + shipping;

  CartProvider() {
    _load();
  }

  void add(Product product, {int quantity = 1, String size = '', String color = ''}) {
    final item = CartItem(
      product: product,
      quantity: quantity,
      size: size,
      color: color,
    );
    final existing = _items[item.key];
    if (existing != null) {
      _items[item.key] = existing.copyWith(quantity: existing.quantity + quantity);
    } else {
      _items[item.key] = item;
    }
    _persist();
    notifyListeners();
  }

  void setQuantity(String key, int quantity) {
    final item = _items[key];
    if (item == null) return;
    if (quantity <= 0) {
      _items.remove(key);
    } else {
      _items[key] = item.copyWith(quantity: quantity);
    }
    _persist();
    notifyListeners();
  }

  void increment(String key) {
    final item = _items[key];
    if (item != null) setQuantity(key, item.quantity + 1);
  }

  void decrement(String key) {
    final item = _items[key];
    if (item != null) setQuantity(key, item.quantity - 1);
  }

  void remove(String key) {
    _items.remove(key);
    _persist();
    notifyListeners();
  }

  void clear() {
    _items.clear();
    _persist();
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(_items.values.map((i) => i.toJson()).toList());
    await prefs.setString(_storageKey, raw);
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      for (final entry in list) {
        final map = entry as Map<String, dynamic>;
        final product = _findProduct(map['productId'] as String);
        if (product == null) continue;
        final item = CartItem(
          product: product,
          quantity: map['quantity'] as int? ?? 1,
          size: map['size'] as String? ?? '',
          color: map['color'] as String? ?? '',
        );
        _items[item.key] = item;
      }
      notifyListeners();
    } catch (_) {
      // Ignore corrupt cache.
    }
  }

  Product? _findProduct(String id) {
    for (final p in MockData.products) {
      if (p.id == id) return p;
    }
    return null;
  }
}
