import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';
import 'package:zi_core_store/zi_core_store.dart';

import 'storage_debug_screen.dart';

class StorageScreen extends StatefulWidget {
  const StorageScreen({super.key});

  @override
  State<StorageScreen> createState() => _StorageScreenState();
}

class _StorageScreenState extends State<StorageScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _favCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameCtrl.text = ZiStore.storage.prefs.userDisplayName.get() ?? '';
    _emailCtrl.text = ZiStore.storage.prefs.userEmail.get() ?? '';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _favCtrl.dispose();
    super.dispose();
  }

  Future<void> _snack(String msg) async {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(milliseconds: 800),
        ),
      );
  }

  void _logAll() {
    final p = ZiStore.storage.prefs;
    final entries = {
      'firstInstallDate': p.firstInstallDate.get() ?? '—',
      'lastOpenDate': p.lastOpenDate.get() ?? '—',
      'sessionCount': '${p.sessionCount.get()}',
      'onboardingCompleted': '${p.onboardingCompleted.get()}',
      'userDisplayName': p.userDisplayName.get() ?? '—',
      'userEmail': p.userEmail.get() ?? '—',
      'guestMode': '${p.guestMode.get()}',
      'themeMode': p.themeMode.get(),
      'fontScale': p.fontScale.get().toStringAsFixed(2),
      'soundEnabled': '${p.soundEnabled.get()}',
      'notificationsEnabled': '${p.notificationsEnabled.get()}',
      'termsAccepted': '${p.termsAccepted.get()}',
      'personalizedAds': '${p.personalizedAds.get()}',
      'isPremium': '${p.isPremium.get()}',
      'premiumSource': p.premiumSource.get() ?? '—',
      'subscriptionExpiry': p.subscriptionExpiry.get() ?? '—',
      'favorites': p.favorites.get().toString(),
    };

    ZiLogger.log('=== Storage Status ===');
    for (final e in entries.entries) {
      ZiLogger.log('${e.key}: ${e.value}');
    }
    ZiLogger.log('======================');
    _snack('Storage status logged to terminal');
  }

  Widget _toggle(
    String title,
    bool value,
    Future<void> Function(bool) onSave,
    String label,
  ) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      value: value,
      onChanged: (v) async {
        await onSave(v);
        await _snack('$label: $v');
        if (mounted) setState(() {});
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = ZiStore.storage.prefs;
    final favs = p.favorites.get();

    return Scaffold(
      appBar: ZiAppBarB(
        title: 'Storage',
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Log all status',
            onPressed: _logAll,
          ),
          IconButton(
            icon: const Icon(Icons.list_alt),
            tooltip: 'All keys',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const StorageDebugScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear all zi_store_ keys',
            onPressed: _confirmClear,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _Section(
            title: 'Lifecycle (auto-tracked)',
            icon: Icons.timeline,
            children: [
              _Row('First install', p.firstInstallDate.get() ?? '—'),
              _Row('Last open', p.lastOpenDate.get() ?? '—'),
              _Row('Session count', '${p.sessionCount.get()}'),
            ],
          ),
          _Section(
            title: 'Onboarding',
            icon: Icons.waving_hand,
            children: [
              _toggle(
                'Onboarding completed',
                p.onboardingCompleted.get(),
                p.onboardingCompleted.set,
                'Onboarding',
              ),
            ],
          ),
          _Section(
            title: 'User profile',
            icon: Icons.person,
            children: [
              _TextRow(
                label: 'Display name',
                controller: _nameCtrl,
                onSave: () async {
                  await p.userDisplayName.set(
                    _nameCtrl.text.isEmpty ? null : _nameCtrl.text,
                  );
                  await _snack('Name saved');
                },
              ),
              _TextRow(
                label: 'Email',
                controller: _emailCtrl,
                onSave: () async {
                  await p.userEmail.set(
                    _emailCtrl.text.isEmpty ? null : _emailCtrl.text,
                  );
                  await _snack('Email saved');
                },
              ),
              _toggle(
                'Guest mode',
                p.guestMode.get(),
                p.guestMode.set,
                'Guest',
              ),
            ],
          ),
          _Section(
            title: 'Preferences',
            icon: Icons.tune,
            children: [
              _DropdownRow(
                label: 'Theme',
                value: p.themeMode.get(),
                items: const ['system', 'light', 'dark'],
                onChanged: (v) async {
                  if (v == null) return;
                  await p.themeMode.set(v);
                  await _snack('Theme: $v');
                  if (mounted) setState(() {});
                },
              ),
              _SliderRow(
                label: 'Font scale',
                initialValue: p.fontScale.get(),
                min: 0.75,
                max: 1.5,
                divisions: 15,
                onSave: (v) async {
                  await p.fontScale.set(v);
                  await _snack('Font scale: ${v.toStringAsFixed(2)}');
                },
              ),
              _toggle(
                'Sound',
                p.soundEnabled.get(),
                p.soundEnabled.set,
                'Sound',
              ),
              _toggle(
                'Notifications',
                p.notificationsEnabled.get(),
                p.notificationsEnabled.set,
                'Notifications',
              ),
            ],
          ),
          _Section(
            title: 'Consent',
            icon: Icons.verified_user_outlined,
            children: [
              _toggle(
                'Terms accepted',
                p.termsAccepted.get(),
                p.termsAccepted.set,
                'T&C',
              ),
              _toggle(
                'Personalized ads',
                p.personalizedAds.get(),
                p.personalizedAds.set,
                'Personalized ads',
              ),
            ],
          ),
          _Section(
            title: 'Premium',
            icon: Icons.workspace_premium,
            children: [
              _toggle('Is premium', p.isPremium.get(), (v) async {
                await p.isPremium.set(v);
                await p.premiumSource.set(v ? 'test' : null);
                await p.subscriptionExpiry.set(
                  v
                      ? DateTime.now()
                            .add(const Duration(days: 30))
                            .toIso8601String()
                      : null,
                );
              }, 'Premium'),
              _Row('Source', p.premiumSource.get() ?? '—'),
              _Row('Expires', p.subscriptionExpiry.get() ?? '—'),
            ],
          ),
          _Section(
            title: 'Favorites (List<String>)',
            icon: Icons.star_outline,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _favCtrl,
                      decoration: const InputDecoration(
                        labelText: 'New favorite',
                        isDense: true,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle),
                    onPressed: () async {
                      final item = _favCtrl.text.trim();
                      if (item.isEmpty) return;
                      if (favs.contains(item)) return _snack('Already exists');
                      await p.favorites.set([...favs, item]);
                      _favCtrl.clear();
                      await _snack('Added: $item');
                      if (mounted) setState(() {});
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (favs.isEmpty)
                const Text(
                  'No favorites',
                  style: TextStyle(fontStyle: FontStyle.italic),
                )
              else
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final f in favs)
                      InputChip(
                        label: Text(f),
                        onDeleted: () async {
                          await p.favorites.set(
                            favs.where((e) => e != f).toList(),
                          );
                          await _snack('Removed: $f');
                          if (mounted) setState(() {});
                        },
                      ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _confirmClear() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear all ZiStore prefs?'),
        content: const Text(
          'Removes every key starting with "zi_store_". Session info is re-seeded.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    final storage = ZiStoreLocalStorage.instance;
    final keys = storage
        .getKeys()
        .where((k) => k.startsWith(ZiStorageKeys.prefix))
        .toList();
    for (final k in keys) {
      await storage.remove(k);
    }
    _nameCtrl.clear();
    _emailCtrl.clear();
    if (!mounted) return;
    await _snack('Cleared ${keys.length} keys');
    setState(() {});
  }
}

class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _Section({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ExpansionTile(
        initiallyExpanded: false,
        leading: Icon(icon),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        children: children,
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  const _Row(this.label, this.value);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(
          child: Text(label, style: const TextStyle(color: Colors.grey)),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
      ],
    ),
  );
}

class _TextRow extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final Future<void> Function() onSave;
  const _TextRow({
    required this.label,
    required this.controller,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            decoration: InputDecoration(labelText: label, isDense: true),
          ),
        ),
        IconButton(icon: const Icon(Icons.save), onPressed: onSave),
      ],
    ),
  );
}

class _DropdownRow<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<T> items;
  final Future<void> Function(T?) onChanged;
  const _DropdownRow({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        DropdownButton<T>(
          value: items.contains(value) ? value : items.first,
          items: [
            for (final i in items)
              DropdownMenuItem(value: i, child: Text(i.toString())),
          ],
          onChanged: onChanged,
        ),
      ],
    ),
  );
}

class _SliderRow extends StatefulWidget {
  final String label;
  final double initialValue;
  final double min;
  final double max;
  final int divisions;
  final Future<void> Function(double) onSave;

  const _SliderRow({
    required this.label,
    required this.initialValue,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onSave,
  });

  @override
  State<_SliderRow> createState() => _SliderRowState();
}

class _SliderRowState extends State<_SliderRow> {
  late double _value = widget.initialValue;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(widget.label)),
            Text(_value.toStringAsFixed(2)),
          ],
        ),
        Slider(
          value: _value.clamp(widget.min, widget.max),
          min: widget.min,
          max: widget.max,
          divisions: widget.divisions,
          onChanged: (v) => setState(() => _value = v),
          onChangeEnd: widget.onSave,
        ),
      ],
    ),
  );
}
