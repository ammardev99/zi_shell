import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zi_core/zi_core_io.dart';

import '../app_shell_io.dart';

// Replace these imports with your actual files if needed.
enum _AssetKind { all, image, svg }

class _ShellAssetItem {
  final String name;
  final String path;
  final _AssetKind kind;
  final String group;

  const _ShellAssetItem({
    required this.name,
    required this.path,
    required this.kind,
    required this.group,
  });
}

class ShellAssetsScreen extends StatefulWidget {
  const ShellAssetsScreen({super.key});

  @override
  State<ShellAssetsScreen> createState() => _ShellAssetsScreenState();
}

class _ShellAssetsScreenState extends State<ShellAssetsScreen> {
  static const List<_ShellAssetItem> _catalog = [
    _ShellAssetItem(
      name: 'logo',
      path: ShellImages.logo,
      kind: _AssetKind.image,
      group: 'Brand',
    ),
    _ShellAssetItem(
      name: 'onBoarding1',
      path: ShellImages.onBoarding1,
      kind: _AssetKind.image,
      group: 'Onboarding',
    ),
    _ShellAssetItem(
      name: 'avPerson',
      path: ShellSVGs.avPerson,
      kind: _AssetKind.svg,
      group: 'Avatars',
    ),
    _ShellAssetItem(
      name: 'avSecure',
      path: ShellSVGs.avSecure,
      kind: _AssetKind.svg,
      group: 'Avatars',
    ),
    _ShellAssetItem(
      name: 'avShop',
      path: ShellSVGs.avShop,
      kind: _AssetKind.svg,
      group: 'Avatars',
    ),
  ];

  final PageController _pageController = PageController();
  final TextEditingController _searchController = TextEditingController();

  _AssetKind _filter = _AssetKind.all;
  int _currentIndex = 0;
  bool _darkPreviewBg = false;
  bool _showGridBounds = true;

  List<_ShellAssetItem> get _filteredItems {
    final q = _searchController.text.trim().toLowerCase();
    return _catalog.where((item) {
      final matchesKind = _filter == _AssetKind.all || item.kind == _filter;
      final matchesQuery =
          q.isEmpty ||
          item.name.toLowerCase().contains(q) ||
          item.path.toLowerCase().contains(q) ||
          item.group.toLowerCase().contains(q);
      return matchesKind && matchesQuery;
    }).toList();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _goTo(int index, int total) {
    if (total == 0) return;
    final clamped = index.clamp(0, total - 1);
    setState(() => _currentIndex = clamped);
    _pageController.animateToPage(
      clamped,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    );
  }

  Future<void> _copyPath(String path) async {
    await Clipboard.setData(ClipboardData(text: path));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Copied: $path')));
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;
    final safeIndex = items.isEmpty
        ? 0
        : _currentIndex.clamp(0, items.length - 1);
    final activeItem = items.isEmpty ? null : items[safeIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shell Assets'),
        actions: [
          IconButton(
            tooltip: 'Toggle frame border',
            icon: Icon(_showGridBounds ? Icons.border_all : Icons.border_clear),
            onPressed: () => setState(() => _showGridBounds = !_showGridBounds),
          ),
          IconButton(
            tooltip: 'Toggle preview background',
            icon: Icon(_darkPreviewBg ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => setState(() => _darkPreviewBg = !_darkPreviewBg),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {
                _currentIndex = 0;
                if (_pageController.hasClients) _pageController.jumpToPage(0);
              }),
              decoration: InputDecoration(
                hintText: 'Search name, group, or path...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _currentIndex = 0);
                        },
                      ),
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                _FilterChip(
                  label: 'All (${_catalog.length})',
                  selected: _filter == _AssetKind.all,
                  onTap: () => _setFilter(_AssetKind.all),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Images',
                  selected: _filter == _AssetKind.image,
                  onTap: () => _setFilter(_AssetKind.image),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'SVGs',
                  selected: _filter == _AssetKind.svg,
                  onTap: () => _setFilter(_AssetKind.svg),
                ),
              ],
            ),
          ),
          if (items.isEmpty)
            const Expanded(
              child: Center(child: Text('No matching shell assets.')),
            )
          else ...[
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: items.length,
                onPageChanged: (idx) => setState(() => _currentIndex = idx),
                itemBuilder: (context, index) => _AssetSlide(
                  item: items[index],
                  darkBg: _darkPreviewBg,
                  showBounds: _showGridBounds,
                  onCopy: () => _copyPath(items[index].path),
                ),
              ),
            ),
            if (activeItem != null)
              _BottomStepper(
                index: safeIndex,
                total: items.length,
                item: activeItem,
                onPrev: safeIndex > 0
                    ? () => _goTo(safeIndex - 1, items.length)
                    : null,
                onNext: safeIndex < items.length - 1
                    ? () => _goTo(safeIndex + 1, items.length)
                    : null,
                onSelect: (idx) => _goTo(idx, items.length),
                items: items,
              ),
          ],
        ],
      ),
    );
  }

  void _setFilter(_AssetKind kind) {
    setState(() {
      _filter = kind;
      _currentIndex = 0;
    });
    if (_pageController.hasClients) {
      _pageController.jumpToPage(0);
    }
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}

class _AssetSlide extends StatelessWidget {
  final _ShellAssetItem item;
  final bool darkBg;
  final bool showBounds;
  final VoidCallback onCopy;

  const _AssetSlide({
    required this.item,
    required this.darkBg,
    required this.showBounds,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    final previewColor = darkBg
        ? const Color(0xFF16191D)
        : const Color(0xFFF3F5F7);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: previewColor,
                borderRadius: BorderRadius.circular(14),
                border: showBounds
                    ? Border.all(color: Theme.of(context).dividerColor)
                    : null,
              ),
              padding: const EdgeInsets.all(24),
              child: Center(child: _buildPreview(item)),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              item.name,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(width: 8),
                            Chip(
                              label: Text(item.group),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        SelectableText(
                          item.path,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(fontFamily: 'monospace'),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy asset path',
                    icon: const Icon(Icons.copy),
                    onPressed: onCopy,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreview(_ShellAssetItem item) {
    switch (item.kind) {
      case _AssetKind.svg:
        return SvgPicture.asset(
          item.path,
          width: 180,
          height: 180,
          placeholderBuilder: (_) => const CircularProgressIndicator(),
        );
      case _AssetKind.image:
      case _AssetKind.all:
        return Image.asset(
          item.path,
          fit: BoxFit.contain,
          // ignore: unnecessary_underscores
          errorBuilder: (_, error, __) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.broken_image_outlined, size: 48),
              const SizedBox(height: 8),
              Text('Failed to load\n${item.path}', textAlign: TextAlign.center),
            ],
          ),
        );
    }
  }
}

class _BottomStepper extends StatelessWidget {
  final int index;
  final int total;
  final _ShellAssetItem item;
  final List<_ShellAssetItem> items;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;
  final ValueChanged<int> onSelect;

  const _BottomStepper({
    required this.index,
    required this.total,
    required this.item,
    required this.items,
    required this.onPrev,
    required this.onNext,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: items.length,
                // ignore: unnecessary_underscores
                separatorBuilder: (_, __) => const SizedBox(width: 6),
                itemBuilder: (context, i) {
                  final selected = i == index;
                  return ChoiceChip(
                    label: Text(items[i].name),
                    selected: selected,
                    onSelected: (_) => onSelect(i),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton.icon(
                  onPressed: onPrev,
                  icon: const Icon(Icons.chevron_left),
                  label: const Text('Prev'),
                ),
                Text('${index + 1} / $total'),
                FilledButton.icon(
                  onPressed: onNext,
                  icon: const Icon(Icons.chevron_right),
                  label: const Text('Next'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
