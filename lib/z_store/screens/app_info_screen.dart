import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zi_core/zi_core_io.dart';
import 'package:zi_core_store/zi_core_store.dart';

class AppInfoScreen extends StatelessWidget {
  const AppInfoScreen({super.key});

  void _toast(BuildContext context, String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(milliseconds: 800),
        ),
      );
  }

  void _copy(BuildContext context, String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ZiLogger.log('$label: $value');
    _toast(context, 'Copied: $value');
  }

  @override
  Widget build(BuildContext context) {
    final info = ZiStore.app.info;
    final sig = info.buildSignature.isEmpty ? '—' : info.buildSignature;

    final raw = {
      'appName': info.appName,
      'packageName': info.packageName,
      'version': info.version,
      'buildNumber': info.buildNumber,
      'buildSignature': sig,
    };

    final formatted = {
      'versionString': info.versionString,
      'versionDisplay': info.versionDisplay,
    };

    final fallbacks = {
      'versionOr("1.0.0")': info.versionOr('1.0.0'),
      'buildNumberOr("0")': info.buildNumberOr('0'),
      'appNameOr("Unknown")': info.appNameOr('Unknown'),
      'packageNameOr("com.x")': info.packageNameOr('com.x'),
    };

    Widget section(String title, Map<String, String> items) => Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            for (final e in items.entries)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 145,
                      child: Text(
                        e.key,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Expanded(
                      child: SelectableText(
                        e.value.isEmpty ? '(empty)' : e.value,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: ZiAppBarB(
        title: 'App Info',
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Log app info',
            onPressed: () {
              ZiLogger.log('=== App Info ===');
              for (final e in {...raw, ...formatted}.entries) {
                ZiLogger.log('${e.key}: ${e.value}');
              }
              ZiLogger.log('================');
              _toast(context, 'App info logged to terminal');
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          section('Raw values', raw),
          const SizedBox(height: 12),
          section('Formatted', formatted),
          const SizedBox(height: 12),
          section('Fallback helpers', fallbacks),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Copy',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.copy),
                    label: const Text('Copy versionString'),
                    onPressed: () =>
                        _copy(context, 'versionString', info.versionString),
                  ),
                  const SizedBox(height: 6),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.copy),
                    label: const Text('Copy packageName'),
                    onPressed: () =>
                        _copy(context, 'packageName', info.packageName),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
