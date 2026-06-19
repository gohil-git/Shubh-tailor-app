import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';

class ShubhTailorApp extends StatefulWidget {
  const ShubhTailorApp({super.key});

  @override
  State<ShubhTailorApp> createState() => _ShubhTailorAppState();
}

class _ShubhTailorAppState extends State<ShubhTailorApp> {
  late final GoRouter _router = buildRouter(context.read<AuthProvider>());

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
