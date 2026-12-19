import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zi_core_store/zi_core_store.dart';

class StorageDebugScreen extends StatefulWidget {
  const StorageDebugScreen({super.key});

  @override
  State<StorageDebugScreen> createState() => _StorageDebugScreenState();
}

class _StorageDebugScreenState extends State<StorageDebugScreen> {
  Map<String, dynamic> _prefs = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final prefs = await SharedPreferences.getInstance();
    final entries = <String, dynamic>{};
    for (final key in prefs.getKeys()) {
      if (key.startsWith(ZiStorageKeys.prefix)) {
        entries[key] = prefs.get(key);
      }
    }
    final sorted = entries.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    if (!mounted) return;
    setState(() {
      _prefs = Map.fromEntries(sorted);
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All prefs (${_prefs.length})'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _load),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _prefs.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'No ZiStore prefs stored yet.\nGo back and toggle something.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView.separated(
                  itemCount: _prefs.length,
                  // ignore: unnecessary_underscores
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) {
                    final entry = _prefs.entries.elementAt(i);
                    final shortKey = entry.key
                        .replaceFirst(ZiStorageKeys.prefix, '');
                    final value = entry.value;
                    return ListTile(
                      dense: true,
                      title: Text(
                        shortKey,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      subtitle: Text(
                        '$value   (${value.runtimeType})',
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      ),
                      onLongPress: () async {
                        final sp = await SharedPreferences.getInstance();
                        await sp.remove(entry.key);
                        await _load();
                      },
                    );
                  },
                ),
    );
  }
}