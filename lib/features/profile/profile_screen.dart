import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/empty_state.dart';
import '../../providers/auth_provider.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (!auth.isAuthenticated) {
      return Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: EmptyState(
          icon: Icons.person_outline,
          title: 'You are not signed in',
          message: 'Sign in to manage your profile, orders and addresses.',
          action: ElevatedButton(
            onPressed: () => context.push('/login'),
            child: const Text('Sign In'),
          ),
        ),
      );
    }

    final user = auth.user!;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        children: [
          Container(
            color: AppColors.primary.withValues(alpha: 0.06),
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(user.name,
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700)),
                          ),
                          if (user.isAdmin)
                            Container(
                              margin: const EdgeInsets.only(left: 8),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.secondary,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text('ADMIN',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(user.email,
                          style: const TextStyle(color: AppColors.textMuted)),
                      if (user.phone.isNotEmpty)
                        Text(user.phone,
                            style:
                                const TextStyle(color: AppColors.textMuted)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _tile(context, Icons.edit_outlined, 'Edit Profile', () {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const EditProfileScreen()));
          }),
          _tile(context, Icons.receipt_long_outlined, 'My Orders',
              () => context.push('/orders')),
          _tile(context, Icons.favorite_border, 'My Wishlist',
              () => context.go('/wishlist')),
          if (user.isAdmin)
            _tile(context, Icons.admin_panel_settings_outlined,
                'Admin Panel', () => context.push('/admin')),
          const Divider(height: 32),
          _tile(context, Icons.logout, 'Logout', () async {
            await context.read<AuthProvider>().logout();
          }, color: AppColors.danger),
          const SizedBox(height: 24),
          const Center(
            child: Text('Shubh Tailor v1.0.0',
                style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _tile(BuildContext context, IconData icon, String title,
      VoidCallback onTap,
      {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.textDark),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted),
      onTap: onTap,
    );
  }
}
