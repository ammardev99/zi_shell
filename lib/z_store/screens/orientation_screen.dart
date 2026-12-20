import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zi_core/zi_core_io.dart';
import 'package:zi_core_store/zi_core_store.dart';

class OrientationScreen extends StatefulWidget {
  const OrientationScreen({super.key});
  @override
  State<OrientationScreen> createState() => _OrientationScreenState();
}

class _OrientationScreenState extends State<OrientationScreen> {
  Future<void> _set(Future<void> Function() fn, String msg) async {
    await fn();
    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(milliseconds: 700),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final o = ZiStore.app.orientation;
    final cur = o.current;
    bool eq(List<DeviceOrientation> t) =>
        cur.length == t.length && cur.toSet().containsAll(t);

    final options = [
      (
        Icons.stay_current_portrait,
        'Portrait',
        [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
        o.portrait,
      ),
      (
        Icons.stay_current_portrait_outlined,
        'Portrait Up',
        [DeviceOrientation.portraitUp],
        o.portraitUp,
      ),
      (
        Icons.stay_current_landscape,
        'Landscape',
        [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight],
        o.landscape,
      ),
      (Icons.screen_rotation, 'All', DeviceOrientation.values, o.all),
      (
        Icons.photo_size_select_small,
        'Custom (Up + Left)',
        [DeviceOrientation.portraitUp, DeviceOrientation.landscapeLeft],
        () => o.set([
          DeviceOrientation.portraitUp,
          DeviceOrientation.landscapeLeft,
        ]),
      ),
    ];

    return Scaffold(
      appBar: ZiAppBarB(title: 'Orientation'),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              cur.isEmpty
                  ? 'Current: system default'
                  : 'Current: ${cur.map((e) => e.name).join(', ')}',
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ),
          for (final (icon, label, dirs, action) in options)
            Card(
              color: eq(dirs)
                  ? Theme.of(context).colorScheme.secondaryContainer
                  : null,
              child: ListTile(
                leading: Icon(icon),
                title: Text(label),
                trailing: Icon(
                  eq(dirs) ? Icons.check_circle : Icons.chevron_right,
                ),
                onTap: () => _set(action, 'Set: $label'),
              ),
            ),
        ],
      ),
    );
  }
}
