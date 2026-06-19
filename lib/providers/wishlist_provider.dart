import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/models/product.dart';
import '../data/repositories/mock_data.dart';

class WishlistProvider extends ChangeNotifier {
  static const _storageKey = 'wishlist_ids_v1';

  final Set<String> _ids = {};

  List<String> get ids => _ids.toList();

  int get count => _ids.length;

  bool get isEmpty => _ids.isEmpty;

  bool contains(String productId) => _ids.contains(productId);

  List<Product> get products => MockData.products
      .where((p) => _ids.contains(p.id))
      .toList();

  WishlistProvider() {
    _load();
  }

  void toggle(String productId) {
    if (_ids.contains(productId)) {
      _ids.remove(productId);
    } else {
      _ids.add(productId);
    }
    _persist();
    notifyListeners();
  }

  void remove(String productId) {
    _ids.remove(productId);
    _persist();
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_storageKey, _ids.toList());
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_storageKey);
    if (stored != null) {
      _ids.addAll(stored);
      notifyListeners();
    }
  }
}
