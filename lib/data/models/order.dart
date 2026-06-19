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
}
