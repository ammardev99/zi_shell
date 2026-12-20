import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';
import 'package:zi_core_store/zi_core_store.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  String _status = 'Ready';
  ZiAppUpdateInfo? _updateInfo;

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(milliseconds: 900),
        ),
      );
  }

  Future<void> _run(
    Future<bool> Function() action,
    String okMsg,
    String failMsg,
  ) async {
    final ok = await action();
    _snack(ok ? okMsg : failMsg);
    if (mounted) setState(() {});
  }

  void _logAllData() {
    final store = ZiStore.store;
    final prefs = ZiStore.storage.prefs;
    final message =
        '''
=== ZiStore Debug Dump ===
Listing:
  packageId:   ${store.packageId}
  iosAppId:    ${store.iosAppId}
  developerId: ${store.developerId}
  listingUrl:  ${store.listingUrl}
Review:
  sessions:             ${prefs.sessionCount.get()}
  reviewRequestedCount: ${prefs.reviewRequestedCount.get()}
  reviewLastShown:      ${prefs.reviewLastShown.get()}
  isThrottleOk:         ${store.review.isThrottleOk()}
Update:
  status:           $_status
  updateAvailable:  ${_updateInfo?.updateAvailable}
  versionCode:      ${_updateInfo?.availableVersionCode}
  immediateAllowed: ${_updateInfo?.immediateUpdateAllowed}
  flexibleAllowed:  ${_updateInfo?.flexibleUpdateAllowed}
  installStatus:    ${_updateInfo?.installStatus}
==========================''';

    ZiLogger.log(message);
    debugPrint(message);
    _snack('Logged store data');
  }

  Future<void> _checkUpdate() async {
    setState(() => _status = 'Checking update…');
    final info = await ZiStore.store.update.check();
    if (!mounted) return;
    setState(() {
      _updateInfo = info;
      _status = info == null
          ? 'No update info (iOS or Play not available)'
          : 'Update available: ${info.updateAvailable}';
    });
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      children: [
        Expanded(
          child: Text(label, style: const TextStyle(color: Colors.grey)),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _btn(IconData icon, String label, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: OutlinedButton.icon(
      icon: Icon(icon),
      label: Text(label),
      onPressed: onTap,
      style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(40)),
    ),
  );

  Widget _section(String title, IconData icon, List<Widget> children) => Card(
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    child: ExpansionTile(
      initiallyExpanded: true,
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      children: children,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final store = ZiStore.store;
    final prefs = ZiStore.storage.prefs;

    return Scaffold(
      appBar: ZiAppBarB(
        title: 'Store',
        actions: [
          IconButton(
            tooltip: 'Print data to terminal',
            icon: const Icon(Icons.terminal),
            onPressed: _logAllData,
          ),
        ],
      ),
      body: ListView(
        children: [
          _section('Listing', Icons.storefront, [
            _row('packageId', store.packageId ?? '—'),
            _row('iosAppId', store.iosAppId ?? '—'),
            _row('developerId', store.developerId ?? '—'),
            _row('listingUrl', store.listingUrl ?? '—'),
            _btn(
              Icons.open_in_new,
              'Open store listing',
              () => _run(store.openListing, 'Opened listing', 'Could not open'),
            ),
            _btn(Icons.share, 'Share app', () async {
              await store.share(message: 'Try this app!');
              _snack('Share sheet shown');
            }),
            _btn(
              Icons.apps,
              'More apps by developer',
              () => _run(
                store.moreApps,
                'Opened more apps',
                'developerId not set',
              ),
            ),
          ]),
          _section('In-app review', Icons.rate_review, [
            _row('sessions', '${prefs.sessionCount.get()}'),
            _row('reviewRequestedCount', '${prefs.reviewRequestedCount.get()}'),
            _row('reviewLastShown', prefs.reviewLastShown.get() ?? '—'),
            _row(
              'isThrottleOk (30d / 3 sess)',
              '${store.review.isThrottleOk()}',
            ),
            _btn(
              Icons.star,
              'Request review (force)',
              () => _run(
                store.review.request,
                'Review requested',
                'Not available / failed',
              ),
            ),

            _btn(
              Icons.star,
              'Request review (force + fallback)',
              () => _requestReviewWithFallback(force: true),
            ),
            _btn(
              Icons.star_outline,
              'Request if eligible (+ fallback)',
              () => _requestReviewWithFallback(force: false),
            ),

            _btn(
              Icons.star_outline,
              'Request if eligible',
              () => _run(
                store.review.requestIfEligible,
                'Review shown',
                'Not eligible right now',
              ),
            ),
          ]),
          _section('In-app update (Android only)', Icons.system_update, [
            _row('status', _status),
            if (_updateInfo != null) ...[
              _row('updateAvailable', '${_updateInfo!.updateAvailable}'),
              _row('versionCode', '${_updateInfo!.availableVersionCode}'),
              _row(
                'immediateAllowed',
                '${_updateInfo!.immediateUpdateAllowed}',
              ),
              _row('flexibleAllowed', '${_updateInfo!.flexibleUpdateAllowed}'),
              _row('installStatus', _updateInfo!.installStatus),
            ],
            _btn(Icons.search, 'Check for update', _checkUpdate),
            _btn(
              Icons.download_for_offline,
              'Immediate update',
              () => _run(
                store.update.immediate,
                'Immediate update triggered',
                'Not allowed',
              ),
            ),
            _btn(
              Icons.cloud_download,
              'Flexible update',
              () => _run(
                store.update.flexible,
                'Flexible update started',
                'Not allowed',
              ),
            ),
            _btn(Icons.restart_alt, 'Complete flexible update', () async {
              await store.update.complete();
              _snack('Complete triggered');
            }),
          ]),
        ],
      ),
    );
  }

  Future<void> _requestReviewWithFallback({bool force = false}) async {
    final store = ZiStore.store;

    final ok = force
        ? await store.review.request()
        : await store.review.requestIfEligible();

    if (ok) {
      _snack('Review flow triggered');
      if (mounted) setState(() {});
      return;
    }

    // Fallback: open the Play Store / App Store listing directly
    final opened = await store.openListing();
    _snack(
      opened
          ? 'Opened store listing (review fallback)'
          : 'Could not open review or store listing',
    );
    if (mounted) setState(() {});
  }
}
