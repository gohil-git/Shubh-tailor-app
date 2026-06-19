import 'package:flutter/material.dart';

import 'empty_state.dart';

/// Temporary scaffold used by features that are wired in later branches.
class PlaceholderScreen extends StatelessWidget {
  final String title;
  final IconData icon;

  const PlaceholderScreen({
    super.key,
    required this.title,
    this.icon = Icons.auto_awesome,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: EmptyState(
        icon: icon,
        title: title,
        message: 'This section is coming soon.',
      ),
    );
  }
}
