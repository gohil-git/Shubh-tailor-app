import 'product.dart';

class CartItem {
  final Product product;
  final int quantity;
  final String size;
  final String color;

  const CartItem({
    required this.product,
    this.quantity = 1,
    this.size = '',
    this.color = '',
  });

  double get total => product.price * quantity;

  /// Unique key for a product + selected variant combination.
  String get key => '${product.id}|$size|$color';

  CartItem copyWith({int? quantity}) => CartItem(
        product: product,
        quantity: quantity ?? this.quantity,
        size: size,
        color: color,
      );

  Map<String, dynamic> toJson() => {
        'productId': product.id,
        'quantity': quantity,
        'size': size,
        'color': color,
      };
}
