import 'address.dart';
import 'cart_item.dart';

enum OrderStatus { placed, confirmed, shipped, delivered, cancelled }

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.placed:
        return 'Placed';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}

class OrderLine {
  final String productName;
  final String image;
  final double price;
  final int quantity;
  final String size;
  final String color;

  const OrderLine({
    required this.productName,
    required this.image,
    required this.price,
    required this.quantity,
    required this.size,
    required this.color,
  });

  factory OrderLine.fromCartItem(CartItem item) => OrderLine(
        productName: item.product.name,
        image: item.product.image,
        price: item.product.price,
        quantity: item.quantity,
        size: item.size,
        color: item.color,
      );

  Map<String, dynamic> toJson() => {
        'productName': productName,
        'image': image,
        'price': price,
        'quantity': quantity,
        'size': size,
        'color': color,
      };

  factory OrderLine.fromJson(Map<String, dynamic> json) => OrderLine(
        productName: json['productName'] as String,
        image: json['image'] as String? ?? '',
        price: (json['price'] as num).toDouble(),
        quantity: json['quantity'] as int,
        size: json['size'] as String? ?? '',
        color: json['color'] as String? ?? '',
      );
}

class Order {
  final String id;
  final List<OrderLine> items;
  final double subtotal;
  final double shipping;
  final double total;
  final OrderStatus status;
  final DateTime date;
  final Address address;
  final String paymentMethod;

  const Order({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.total,
    required this.status,
    required this.date,
    required this.address,
    required this.paymentMethod,
  });

  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);

  Map<String, dynamic> toJson() => {
        'id': id,
        'items': items.map((i) => i.toJson()).toList(),
        'subtotal': subtotal,
        'shipping': shipping,
        'total': total,
        'status': status.name,
        'date': date.toIso8601String(),
        'address': address.toJson(),
        'paymentMethod': paymentMethod,
      };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json['id'] as String,
        items: (json['items'] as List<dynamic>)
            .map((e) => OrderLine.fromJson(e as Map<String, dynamic>))
            .toList(),
        subtotal: (json['subtotal'] as num).toDouble(),
        shipping: (json['shipping'] as num).toDouble(),
        total: (json['total'] as num).toDouble(),
        status: OrderStatus.values.firstWhere(
          (s) => s.name == json['status'],
          orElse: () => OrderStatus.placed,
        ),
        date: DateTime.parse(json['date'] as String),
        address: Address.fromJson(json['address'] as Map<String, dynamic>),
        paymentMethod: json['paymentMethod'] as String? ?? 'COD',
      );
}
