import 'package:flutter/material.dart';

import 'screens/ads_screen.dart';
import 'screens/app_info_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/orientation_screen.dart';
import 'screens/storage_screen.dart';
import 'screens/store_screen.dart';

class StoreHomeScreen extends StatelessWidget {
  const StoreHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ZiStore Test')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _Card(
            icon: Icons.storage,
            title: 'Storage',
            subtitle: 'SharedPreferences pref API',
            onTap: () => _push(context, const StorageScreen()),
          ),
          _Card(
            icon: Icons.info_outline,
            title: 'App Info',
            subtitle: 'version, package, app name',
            onTap: () => _push(context, const AppInfoScreen()),
          ),
          _Card(
            icon: Icons.screen_rotation,
            title: 'Orientation',
            subtitle: 'portrait / landscape / all',
            onTap: () => _push(context, const OrientationScreen()),
          ),
          // Add a new _Card:
          _Card(
            icon: Icons.storefront,
            title: 'Store',
            subtitle: 'listing, review, update',
            onTap: () => _push(context, const StoreScreen()),
          ),
          _Card(
            icon: Icons.ads_click,
            title: 'Ads',
            subtitle: 'banner, interstitial, open, rewarded',
            onTap: () => _push(context, const AdsScreen()),
          ),
          _Card(
            icon: Icons.lock_open,
            title: 'Auth',
            subtitle: 'Google sign-in, biometrics',
            onTap: () => _push(context, const AuthScreen()),
          ),
        ],
      ),
    );
  }

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }
}

class _Card extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _Card({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
