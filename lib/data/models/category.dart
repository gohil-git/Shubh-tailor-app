import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final String imageUrl;
  final IconData icon;

  const Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.icon,
  });
}
