import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';

import 'z_store_io.dart';

class StoreHomeScreen extends StatelessWidget {
  const StoreHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ZiAppBarB(title: 'ZiStore Services', centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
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

          Divider(),
          Divider(),

          _Card(
            icon: Icons.storage,
            title: 'Storage',
            subtitle: 'SharedPreferences pref API',
            onTap: () => _push(context, const StorageScreen()),
          ),

          Divider(),
          Divider(),

          _Card(
            icon: Icons.lock_open,
            title: 'Auth',
            subtitle: 'Google sign-in, biometrics',
            onTap: () => _push(context, const AuthScreen()),
          ),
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
