import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';
import 'package:zi_core_store/zi_core_store.dart';

class AdsScreen extends StatefulWidget {
  const AdsScreen({super.key});

  @override
  State<AdsScreen> createState() => _AdsScreenState();
}

class _AdsScreenState extends State<AdsScreen> {
  String _lastResult = 'Ready';
  bool _showBanner = false;

  Future<void> _snack(String msg) async {
    if (!mounted) return;
    setState(() => _lastResult = msg);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(milliseconds: 900),
        ),
      );
  }

  Future<void> _printAdsDebugInfo() async {
    final s = ZiStore.ads;
    final cfg = s.config;
    final prefs = ZiStore.storage.prefs;

    debugPrint('================ [ZI ADS DEBUG] ================');
    debugPrint('Status:');
    debugPrint('  initialized       : ${s.isInitialized}');
    debugPrint('  config.enabled    : ${cfg.enabled}');
    debugPrint('  useTestAds        : ${cfg.useTestAds}');
    debugPrint('  isPremium         : ${s.isPremium}');
    debugPrint('  adsEnabledRemote  : ${s.isAdsEnabledRemote}');
    debugPrint('  shouldShowAnyAds  : ${s.shouldShowAnyAds}');
    debugPrint('Per-type gates:');
    debugPrint('  showBanner        : ${s.showBanner}');
    debugPrint('  showInterstitial  : ${s.showInterstitial}');
    debugPrint('  showOpen          : ${s.showOpen}');
    debugPrint('  showRewarded      : ${s.showRewarded}');
    debugPrint('Ad Unit IDs (resolved):');
    debugPrint('  banner            : ${ZiAdsIds.banner(cfg)}');
    debugPrint('  interstitial      : ${ZiAdsIds.interstitial(cfg)}');
    debugPrint('  rewarded          : ${ZiAdsIds.rewarded(cfg)}');
    debugPrint('  open              : ${ZiAdsIds.open(cfg)}');
    debugPrint('Config IDs (raw):');
    debugPrint('  androidBannerId   : ${cfg.androidBannerId}');
    debugPrint('  androidInterId    : ${cfg.androidInterstitialId}');
    debugPrint('  androidRewardId   : ${cfg.androidRewardedId}');
    debugPrint('  androidOpenId     : ${cfg.androidOpenId}');
    debugPrint('  iosBannerId       : ${cfg.iosBannerId}');
    debugPrint('  iosInterId        : ${cfg.iosInterstitialId}');
    debugPrint('  iosRewardId       : ${cfg.iosRewardedId}');
    debugPrint('  iosOpenId         : ${cfg.iosOpenId}');
    debugPrint('Ad states:');
    debugPrint(
      '  interstitial      : loaded=${s.interstitial.isLoaded}, '
      'loading=${s.interstitial.isLoading}, shouldShow=${s.interstitial.shouldShow}',
    );
    debugPrint(
      '  open              : loaded=${s.open.isLoaded}, '
      'shouldShow=${s.open.shouldShow}',
    );
    debugPrint('  rewarded          : loaded=${s.rewarded.isLoaded}');
    debugPrint('Prefs / throttling:');
    debugPrint('  sessionCount      : ${prefs.sessionCount.get()}');
    debugPrint('  lastInterstitial  : ${prefs.lastInterstitialShown.get()}');
    debugPrint('  lastOpenAd        : ${prefs.lastOpenAdShown.get()}');
    debugPrint('  minSessionsInter  : ${cfg.minSessionsBeforeInterstitial}');
    debugPrint('  minSessionsOpen   : ${cfg.minSessionsBeforeOpen}');
    debugPrint('  interGapSec       : ${cfg.interstitialMinGapSec}');
    debugPrint('  openGapSec        : ${cfg.openMinGapSec}');
    debugPrint('================================================');

    await _snack('Ads debug info printed to console');
  }

  @override
  Widget build(BuildContext context) {
    final s = ZiStore.ads;

    return Scaffold(
      appBar: ZiAppBarB(
        title: 'Ads',
        actions: [
          IconButton(
            icon: const Icon(Icons.bug_report),
            tooltip: 'Print ads debug info',
            onPressed: _printAdsDebugInfo,
          ),
        ],
      ),
      body: ListView(
        children: [
          _Section(
            title: 'Status',
            icon: Icons.info_outline,
            children: [
              _Row('initialized', '${s.isInitialized}'),
              _Row('config.enabled', '${s.config.enabled}'),
              _Row('useTestAds', '${s.config.useTestAds}'),
              _Row('isPremium', '${s.isPremium}'),
              _Row('adsEnabledRemote', '${s.isAdsEnabledRemote}'),
              _Row('shouldShowAnyAds', '${s.shouldShowAnyAds}'),
            ],
          ),

          _Section(
            title: 'Per-type gates',
            icon: Icons.tune,
            children: [
              _Row('showBanner', '${s.showBanner}'),
              _Row('showInterstitial', '${s.showInterstitial}'),
              _Row('showOpen', '${s.showOpen}'),
              _Row('showRewarded', '${s.showRewarded}'),
            ],
          ),

          _Section(
            title: 'Banner',
            icon: Icons.view_agenda_outlined,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Show banner'),
                value: _showBanner,
                onChanged: (v) => setState(() => _showBanner = v),
              ),
              if (_showBanner) ...[
                const SizedBox(height: 8),
                const ZiAdsBanner(),
                const SizedBox(height: 8),
              ],
            ],
          ),

          // _BannerFeedDemo(itemCount: 10),
          _Section(
            title: 'Banner in Feed',
            icon: Icons.view_list_outlined,
            children: const [_ResponsiveBannerFeedSection(itemCount: 8)],
          ),

          _Section(
            title: 'Interstitial',
            icon: Icons.fullscreen,
            children: [
              _Row('isLoaded', '${s.interstitial.isLoaded}'),
              _Row('isLoading', '${s.interstitial.isLoading}'),
              _Row('shouldShow', '${s.interstitial.shouldShow}'),
              _Action(
                label: 'Preload',
                icon: Icons.download,
                onTap: () async {
                  await s.interstitial.preload();
                  await _snack(
                    s.interstitial.isLoaded ? 'Loaded' : 'Failed to load',
                  );
                },
              ),
              _Action(
                label: 'Show',
                icon: Icons.play_arrow,
                onTap: () async {
                  final ok = await s.interstitial.show();
                  await _snack(ok ? 'Shown' : 'Blocked or failed');
                },
              ),
            ],
          ),

          _Section(
            title: 'App Open',
            icon: Icons.app_blocking,
            children: [
              _Row('isLoaded', '${s.open.isLoaded}'),
              _Row('shouldShow', '${s.open.shouldShow}'),
              _Action(
                label: 'Preload',
                icon: Icons.download,
                onTap: () async {
                  await s.open.preload();
                  await _snack(s.open.isLoaded ? 'Loaded' : 'Failed to load');
                },
              ),
              _Action(
                label: 'Show if eligible',
                icon: Icons.play_arrow,
                onTap: () async {
                  final ok = await s.open.showIfEligible();
                  await _snack(ok ? 'Shown' : 'Blocked or failed');
                },
              ),
              _Action(
                label: 'Show (force)',
                icon: Icons.flash_on,
                onTap: () async {
                  final ok = await s.open.show();
                  await _snack(ok ? 'Shown' : 'Blocked or failed');
                },
              ),
            ],
          ),

          _Section(
            title: 'Rewarded',
            icon: Icons.card_giftcard,
            children: [
              _Row('isLoaded', '${s.rewarded.isLoaded}'),
              _Action(
                label: 'Preload',
                icon: Icons.download,
                onTap: () async {
                  await s.rewarded.preload();
                  await _snack(
                    s.rewarded.isLoaded ? 'Loaded' : 'Failed to load',
                  );
                },
              ),
              _Action(
                label: 'Show',
                icon: Icons.play_arrow,
                onTap: () async {
                  final ok = await s.rewarded.show(
                    onReward: () {
                      _snack('REWARD GRANTED!');
                    },
                    onDismiss: () {
                      _snack('Dismissed');
                    },
                  );
                  if (!ok) await _snack('Blocked or failed');
                },
              ),
            ],
          ),

          _Section(
            title: 'Toggle premium',
            icon: Icons.workspace_premium,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Is premium'),
                value: ZiStore.storage.prefs.isPremium.get(),
                onChanged: (v) async {
                  await ZiStore.storage.prefs.isPremium.set(v);
                  await _snack('Premium: $v');
                  setState(() {});
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Ads enabled (remote)'),
                value: ZiStore.storage.prefs.adsEnabledRemote.get(),
                onChanged: (v) async {
                  await ZiStore.storage.prefs.adsEnabledRemote.set(v);
                  await _snack('Remote ads: $v');
                  setState(() {});
                },
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              'Last: $_lastResult',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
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
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: Colors.grey)),
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _Action extends StatelessWidget {
  final String label;
  final IconData icon;
  final Future<void> Function() onTap;

  const _Action({required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: OutlinedButton.icon(
        icon: Icon(icon),
        label: Text(label),
        onPressed: onTap,
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(40)),
      ),
    );
  }
}

class _ResponsiveBannerFeedSection extends StatefulWidget {
  const _ResponsiveBannerFeedSection({required this.itemCount});

  final int itemCount;

  @override
  State<_ResponsiveBannerFeedSection> createState() =>
      _ResponsiveBannerFeedSectionState();
}

class _ResponsiveBannerFeedSectionState
    extends State<_ResponsiveBannerFeedSection> {
  final Map<int, int> _slotVersions = {};

  @override
  Widget build(BuildContext context) {
    final s = ZiStore.ads;
    if (!s.showBanner) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Text('Banner gated off (showBanner == false)'),
      );
    }

    final isWide = MediaQuery.sizeOf(context).width >= 600;

    return LayoutBuilder(
      builder: (context, constraints) {
        // final bannerHeight = isWide ? 90.0 : 80.0;
        final pairCount = (widget.itemCount + 1) ~/ 2;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: List.generate(pairCount, (pairIndex) {
            final firstTile = pairIndex * 2 + 1;
            final secondTile = firstTile + 1;
            final hasSecond = secondTile <= widget.itemCount;
            final bannerSlot = pairIndex + 1;
            final version = _slotVersions[bannerSlot] ?? 1;

            return Column(
              key: ValueKey('pair_$bannerSlot'),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (isWide && hasSecond)
                  Row(
                    children: [
                      Expanded(child: _buildTile(context, firstTile, isWide)),
                      const SizedBox(width: 8),
                      Expanded(child: _buildTile(context, secondTile, isWide)),
                    ],
                  )
                else ...[
                  _buildTile(context, firstTile, isWide),
                  if (hasSecond) _buildTile(context, secondTile, isWide),
                ],
                SizedBox(
                  width: constraints.maxWidth,
                  // height: bannerHeight,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Center(
                      child: ZiAdsBanner(
                        key: ValueKey('zi_banner_${bannerSlot}_v$version'),
                      ),
                    ),
                  ),
                ),
                if (pairIndex < pairCount - 1) const Divider(height: 16),
              ],
            );
          }),
        );
      },
    );
  }

  Widget _buildTile(BuildContext context, int tileNumber, bool isWide) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        dense: !isWide,
        leading: CircleAvatar(child: Text('$tileNumber')),
        title: Text('Tile $tileNumber'),
        subtitle: const Text('Sample list item'),
      ),
    );
  }
}
