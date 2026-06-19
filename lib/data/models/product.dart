import 'review.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String categoryId;
  final List<String> images;
  final List<String> sizes;
  final List<String> colors;
  final String fabric;
  final double rating;
  final int stock;
  final bool isFeatured;
  final List<String> tags;
  final List<Review> reviews;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.categoryId,
    required this.images,
    this.sizes = const [],
    this.colors = const [],
    this.fabric = '',
    this.rating = 0,
    this.stock = 0,
    this.isFeatured = false,
    this.tags = const [],
    this.reviews = const [],
  });

  String get image => images.isNotEmpty ? images.first : '';

  bool get inStock => stock > 0;

  bool get hasDiscount => originalPrice != null && originalPrice! > price;

  int get discountPercent =>
      hasDiscount ? (((originalPrice! - price) / originalPrice!) * 100).round() : 0;

  int get reviewCount => reviews.length;
}
