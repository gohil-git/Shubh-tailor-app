import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class ShubhTailorApp extends StatefulWidget {
  const ShubhTailorApp({super.key});

  @override
  State<ShubhTailorApp> createState() => _ShubhTailorAppState();
}

class _ShubhTailorAppState extends State<ShubhTailorApp> {
  late final GoRouter _router = buildRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Shubh Tailor',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: _router,
    );
  }
}
