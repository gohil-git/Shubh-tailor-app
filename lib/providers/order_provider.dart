import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../data/models/address.dart';
import '../data/models/cart_item.dart';
import '../data/models/order.dart';

class OrderProvider extends ChangeNotifier {
  static const _storageKey = 'orders_v1';

  final _uuid = const Uuid();
  final List<Order> _orders = [];

  List<Order> get orders =>
      List.unmodifiable(_orders.reversed.toList());

  bool get isEmpty => _orders.isEmpty;

  OrderProvider() {
    _load();
  }

  Order? byId(String id) {
    for (final o in _orders) {
      if (o.id == id) return o;
    }
    return null;
  }

  Order placeOrder({
    required List<CartItem> items,
    required double subtotal,
    required double shipping,
    required Address address,
    required String paymentMethod,
  }) {
    final order = Order(
      id: 'ST${_uuid.v4().substring(0, 8).toUpperCase()}',
      items: items.map(OrderLine.fromCartItem).toList(),
      subtotal: subtotal,
      shipping: shipping,
      total: subtotal + shipping,
      status: OrderStatus.placed,
      date: DateTime.now(),
      address: address,
      paymentMethod: paymentMethod,
    );
    _orders.add(order);
    _persist();
    notifyListeners();
    return order;
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(_orders.map((o) => o.toJson()).toList());
    await prefs.setString(_storageKey, raw);
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      _orders
        ..clear()
        ..addAll(list.map((e) => Order.fromJson(e as Map<String, dynamic>)));
      notifyListeners();
    } catch (_) {
      // Ignore corrupt cache.
    }
  }
}
