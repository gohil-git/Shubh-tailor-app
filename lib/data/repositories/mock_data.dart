import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/product.dart';
import '../models/review.dart';

/// Static seed data for the Shubh Tailor catalog.
///
/// Images use picsum.photos seeds so they render deterministically without a
/// backend. Replace with real product imagery when wiring a live API.
class MockData {
  MockData._();

  static String _img(String seed) => 'https://picsum.photos/seed/$seed/600/800';

  static const List<Category> categories = [
    Category(
      id: 'c_sarees',
      name: 'Sarees',
      imageUrl: 'https://picsum.photos/seed/sarees/600/800',
      icon: Icons.dry_cleaning,
    ),
    Category(
      id: 'c_kurtis',
      name: 'Kurtis',
      imageUrl: 'https://picsum.photos/seed/kurtis/600/800',
      icon: Icons.checkroom,
    ),
    Category(
      id: 'c_lehengas',
      name: 'Lehengas',
      imageUrl: 'https://picsum.photos/seed/lehengas/600/800',
      icon: Icons.celebration,
    ),
    Category(
      id: 'c_gowns',
      name: 'Gowns',
      imageUrl: 'https://picsum.photos/seed/gowns/600/800',
      icon: Icons.woman,
    ),
    Category(
      id: 'c_suits',
      name: 'Salwar Suits',
      imageUrl: 'https://picsum.photos/seed/suits/600/800',
      icon: Icons.style,
    ),
    Category(
      id: 'c_dupattas',
      name: 'Dupattas',
      imageUrl: 'https://picsum.photos/seed/dupattas/600/800',
      icon: Icons.waves,
    ),
    Category(
      id: 'c_blouses',
      name: 'Blouses',
      imageUrl: 'https://picsum.photos/seed/blouses/600/800',
      icon: Icons.accessibility_new,
    ),
    Category(
      id: 'c_accessories',
      name: 'Accessories',
      imageUrl: 'https://picsum.photos/seed/accessories/600/800',
      icon: Icons.diamond,
    ),
  ];

  static const _sizes = ['XS', 'S', 'M', 'L', 'XL'];
  static const _freeSize = ['Free Size'];

  static final List<Review> _sampleReviews = [
    Review(
      id: 'r1',
      userName: 'Priya S.',
      rating: 5,
      comment: 'Beautiful fabric and perfect stitching. Loved it!',
      date: DateTime(2026, 4, 12),
    ),
    Review(
      id: 'r2',
      userName: 'Anjali M.',
      rating: 4,
      comment: 'Great quality, colour is slightly different from photo.',
      date: DateTime(2026, 3, 28),
    ),
    Review(
      id: 'r3',
      userName: 'Neha K.',
      rating: 5,
      comment: 'Got so many compliments. Will order again.',
      date: DateTime(2026, 5, 2),
    ),
  ];

  static final List<Product> products = [
    Product(
      id: 'p_saree_1',
      name: 'Banarasi Silk Saree',
      description:
          'Handwoven Banarasi silk saree with intricate golden zari work. '
          'Comes with an unstitched matching blouse piece. A timeless choice '
          'for weddings and festive occasions.',
      price: 4999,
      originalPrice: 7999,
      categoryId: 'c_sarees',
      images: [_img('saree1a'), _img('saree1b'), _img('saree1c')],
      sizes: _freeSize,
      colors: ['Maroon', 'Royal Blue', 'Emerald'],
      fabric: 'Pure Silk',
      rating: 4.7,
      stock: 12,
      isFeatured: true,
      tags: ['wedding', 'festive', 'silk'],
      reviews: _sampleReviews,
    ),
    Product(
      id: 'p_saree_2',
      name: 'Georgette Floral Saree',
      description:
          'Lightweight georgette saree with a delicate floral print and '
          'scalloped lace border. Perfect for daytime gatherings.',
      price: 1899,
      originalPrice: 2999,
      categoryId: 'c_sarees',
      images: [_img('saree2a'), _img('saree2b')],
      sizes: _freeSize,
      colors: ['Peach', 'Mint', 'Lavender'],
      fabric: 'Georgette',
      rating: 4.3,
      stock: 20,
      isFeatured: true,
      tags: ['casual', 'floral'],
    ),
    Product(
      id: 'p_kurti_1',
      name: 'Cotton Anarkali Kurti',
      description:
          'Breathable cotton Anarkali kurti with block-printed motifs and a '
          'flared silhouette. Pairs beautifully with leggings or palazzos.',
      price: 1299,
      originalPrice: 1799,
      categoryId: 'c_kurtis',
      images: [_img('kurti1a'), _img('kurti1b')],
      sizes: _sizes,
      colors: ['Indigo', 'Mustard', 'White'],
      fabric: 'Cotton',
      rating: 4.5,
      stock: 35,
      isFeatured: true,
      tags: ['casual', 'cotton', 'office'],
      reviews: _sampleReviews,
    ),
    Product(
      id: 'p_kurti_2',
      name: 'Rayon Printed Straight Kurti',
      description:
          'Soft rayon straight-cut kurti with contemporary geometric prints. '
          'An everyday essential for work and college.',
      price: 899,
      categoryId: 'c_kurtis',
      images: [_img('kurti2a'), _img('kurti2b')],
      sizes: _sizes,
      colors: ['Teal', 'Coral', 'Black'],
      fabric: 'Rayon',
      rating: 4.1,
      stock: 50,
      tags: ['casual', 'everyday'],
    ),
    Product(
      id: 'p_lehenga_1',
      name: 'Bridal Velvet Lehenga',
      description:
          'Opulent velvet bridal lehenga with heavy hand-embroidery, sequins '
          'and a matching dupatta. Crafted for your big day.',
      price: 18999,
      originalPrice: 24999,
      categoryId: 'c_lehengas',
      images: [_img('leh1a'), _img('leh1b'), _img('leh1c')],
      sizes: _sizes,
      colors: ['Red', 'Wine', 'Rust'],
      fabric: 'Velvet',
      rating: 4.9,
      stock: 5,
      isFeatured: true,
      tags: ['wedding', 'bridal', 'premium'],
      reviews: _sampleReviews,
    ),
    Product(
      id: 'p_lehenga_2',
      name: 'Georgette Party Lehenga',
      description:
          'Flowy georgette lehenga with mirror work and a ruffled dupatta. '
          'Light enough to dance the night away.',
      price: 6999,
      originalPrice: 9499,
      categoryId: 'c_lehengas',
      images: [_img('leh2a'), _img('leh2b')],
      sizes: _sizes,
      colors: ['Sky Blue', 'Pink', 'Sea Green'],
      fabric: 'Georgette',
      rating: 4.4,
      stock: 10,
      tags: ['party', 'festive'],
    ),
    Product(
      id: 'p_gown_1',
      name: 'Embroidered Evening Gown',
      description:
          'Floor-length flared gown with thread embroidery on the yoke and a '
          'fit-and-flare silhouette. A statement piece for receptions.',
      price: 5499,
      originalPrice: 7499,
      categoryId: 'c_gowns',
      images: [_img('gown1a'), _img('gown1b')],
      sizes: _sizes,
      colors: ['Navy', 'Wine', 'Black'],
      fabric: 'Net',
      rating: 4.6,
      stock: 8,
      isFeatured: true,
      tags: ['party', 'reception'],
      reviews: _sampleReviews,
    ),
    Product(
      id: 'p_gown_2',
      name: 'Satin Slip Gown',
      description:
          'Minimal satin slip gown with a cowl neckline and side slit. '
          'Effortless elegance for dinner dates.',
      price: 2499,
      categoryId: 'c_gowns',
      images: [_img('gown2a'), _img('gown2b')],
      sizes: _sizes,
      colors: ['Champagne', 'Emerald', 'Black'],
      fabric: 'Satin',
      rating: 4.2,
      stock: 15,
      tags: ['party', 'minimal'],
    ),
    Product(
      id: 'p_suit_1',
      name: 'Chanderi Salwar Suit',
      description:
          'Elegant unstitched Chanderi suit set with subtle gold sheen, '
          'matching bottom and dupatta. Tailoring available in-store.',
      price: 3299,
      originalPrice: 4299,
      categoryId: 'c_suits',
      images: [_img('suit1a'), _img('suit1b')],
      sizes: _freeSize,
      colors: ['Beige', 'Powder Blue', 'Rose'],
      fabric: 'Chanderi',
      rating: 4.5,
      stock: 18,
      isFeatured: true,
      tags: ['festive', 'unstitched'],
      reviews: _sampleReviews,
    ),
    Product(
      id: 'p_suit_2',
      name: 'Cotton Palazzo Suit Set',
      description:
          'Comfortable ready-to-wear cotton suit with palazzo pants and a '
          'printed dupatta. Ideal for summer days.',
      price: 1699,
      originalPrice: 2199,
      categoryId: 'c_suits',
      images: [_img('suit2a'), _img('suit2b')],
      sizes: _sizes,
      colors: ['Yellow', 'Green', 'Pink'],
      fabric: 'Cotton',
      rating: 4.0,
      stock: 25,
      tags: ['casual', 'summer'],
    ),
    Product(
      id: 'p_dupatta_1',
      name: 'Phulkari Embroidered Dupatta',
      description:
          'Vibrant Phulkari hand-embroidered dupatta that instantly elevates '
          'any plain suit or kurti.',
      price: 999,
      originalPrice: 1499,
      categoryId: 'c_dupattas',
      images: [_img('dup1a'), _img('dup1b')],
      sizes: _freeSize,
      colors: ['Red', 'Orange', 'Fuchsia'],
      fabric: 'Cotton',
      rating: 4.3,
      stock: 40,
      tags: ['accessory', 'embroidered'],
    ),
    Product(
      id: 'p_blouse_1',
      name: 'Designer Embroidered Blouse',
      description:
          'Ready-to-wear designer blouse with sequin and bead work. '
          'Customisable padding and fit available.',
      price: 1499,
      originalPrice: 1999,
      categoryId: 'c_blouses',
      images: [_img('blouse1a'), _img('blouse1b')],
      sizes: _sizes,
      colors: ['Gold', 'Silver', 'Black'],
      fabric: 'Silk Blend',
      rating: 4.4,
      stock: 22,
      tags: ['designer', 'party'],
    ),
    Product(
      id: 'p_acc_1',
      name: 'Kundan Jewellery Set',
      description:
          'Traditional Kundan necklace and earring set with pearl drops. '
          'The finishing touch to your festive look.',
      price: 2199,
      originalPrice: 3199,
      categoryId: 'c_accessories',
      images: [_img('acc1a'), _img('acc1b')],
      sizes: _freeSize,
      colors: ['Gold'],
      fabric: 'Alloy',
      rating: 4.6,
      stock: 14,
      isFeatured: true,
      tags: ['jewellery', 'festive'],
      reviews: _sampleReviews,
    ),
    Product(
      id: 'p_acc_2',
      name: 'Embellished Potli Bag',
      description:
          'Hand-embellished potli bag with a drawstring closure. Roomy enough '
          'for all your wedding-day essentials.',
      price: 799,
      categoryId: 'c_accessories',
      images: [_img('acc2a'), _img('acc2b')],
      sizes: _freeSize,
      colors: ['Maroon', 'Gold', 'Teal'],
      fabric: 'Silk',
      rating: 4.1,
      stock: 30,
      tags: ['bag', 'festive'],
    ),
    Product(
      id: 'p_kurti_3',
      name: 'Chikankari Kurti',
      description:
          'Authentic Lucknowi Chikankari kurti with delicate white thread '
          'work on pastel cotton. Understated elegance.',
      price: 1599,
      originalPrice: 2099,
      categoryId: 'c_kurtis',
      images: [_img('kurti3a'), _img('kurti3b')],
      sizes: _sizes,
      colors: ['White', 'Powder Blue', 'Peach'],
      fabric: 'Cotton',
      rating: 4.7,
      stock: 28,
      isFeatured: true,
      tags: ['chikankari', 'cotton'],
      reviews: _sampleReviews,
    ),
    Product(
      id: 'p_saree_3',
      name: 'Kanjivaram Silk Saree',
      description:
          'Classic Kanjivaram silk saree with a contrast border and rich pallu. '
          'A South-Indian wedding essential.',
      price: 8999,
      originalPrice: 11999,
      categoryId: 'c_sarees',
      images: [_img('saree3a'), _img('saree3b')],
      sizes: _freeSize,
      colors: ['Mustard', 'Magenta', 'Teal'],
      fabric: 'Pure Silk',
      rating: 4.8,
      stock: 7,
      tags: ['wedding', 'silk', 'premium'],
    ),
  ];
}
