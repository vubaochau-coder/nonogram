import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/data/custom_levels/custom_level_play.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:provider/provider.dart';

import 'widgets/confirm_delete_dialog_widget.dart';
import 'widgets/create_level_tile_widget.dart';

/// "Sáng tạo", laid out as Pixel Akari's: "Quét QR" in the app bar, the
/// "Của tôi (n)" / "Nhận được (n)" tabs under it and a floating "Tạo màn
/// mới" button. Tap one of mine to edit it, its QR button to share it; tap
/// a received one to play it; long press any level to delete it.
class CreateHubScreen extends StatefulWidget {
  const CreateHubScreen({super.key});

  @override
  State<CreateHubScreen> createState() => _CreateHubScreenState();
}

class _CreateHubScreenState extends State<CreateHubScreen> {
  late final _repository = context.read<CustomLevelRepository>();
  StreamSubscription<void>? _changes;

  /// Difficulty labels, worked out once per saved entry.
  final _difficulties = Expando<String>();

  @override
  void initState() {
    super.initState();
    _changes = _repository.changes.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _changes?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final mine = _repository.mine;
    final received = _repository.received;
    return DefaultTabController(
      length: 2,
      // Open on "Received" when something new arrived.
      initialIndex: received.any(_isNew) ? 1 : 0,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.createTitle),
          actions: [
            TextButton.icon(
              key: const ValueKey('create-scan'),
              onPressed: () => context.navigate(const ScanLevelIntent()),
              icon: const Icon(LucideIcons.scanLine, size: 18),
              label: Text(l10n.createScanQr),
            ),
            const SizedBox(width: 8),
          ],
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.createTabMine(mine.length)),
              Tab(text: l10n.createTabReceived(received.length)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _list(context, mine, empty: l10n.createEmptyMine),
            _list(context, received, empty: l10n.createEmptyReceived),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          key: const ValueKey('create-new-level'),
          onPressed: () => context.navigate(const LevelEditorIntent()),
          icon: const Icon(LucideIcons.plus),
          label: Text(l10n.createNewLevel),
        ),
      ),
    );
  }

  static bool _isNew(CustomLevelEntry e) =>
      e.status == CustomLevelStatus.unplayed;

  Widget _list(
    BuildContext context,
    List<CustomLevelEntry> entries, {
    required String empty,
  }) {
    if (entries.isEmpty) return _Empty(text: empty);
    return ListView.separated(
      // Room at the bottom for the floating button.
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      itemCount: entries.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, i) => _tile(context, entries[i]),
    );
  }

  Widget _tile(BuildContext context, CustomLevelEntry entry) {
    final own = entry.origin == CustomLevelOrigin.mine;
    void play() => context.navigate(
      CustomPlayIntent(customLevel: CustomLevelPlay(_repository, entry)),
    );
    return CreateLevelTileWidget(
      key: ValueKey('create-tile-${entry.id}'),
      entry: entry,
      details: _details(entry),
      onTap: own
          ? () => context.navigate(LevelEditorIntent(entryId: entry.id))
          : play,
      onLongPress: () async {
        if (await confirmDelete(context, entry.level.title)) {
          await _repository.delete(entry.id);
        }
      },
      onShare: own && entry.checked
          ? () => context.navigate(ShareLevelIntent(entryId: entry.id))
          : null,
    );
  }

  /// "size · difficulty · author", as on Pixel Akari's tiles. A draft has
  /// no difficulty: it may not be solvable yet.
  String _details(CustomLevelEntry entry) {
    final level = entry.level;
    return [
      '${level.cols}×${level.rows}',
      if (entry.status != CustomLevelStatus.draft) _difficulty(entry),
      if (level.author.isNotEmpty) level.author,
    ].join(' · ');
  }

  String _difficulty(CustomLevelEntry entry) => _difficulties[entry] ??= context
      .l10n
      .nonogramDashboardDifficulty(CustomLevelPlay.puzzleOf(entry).difficulty);
}

/// An empty tab: an icon, what to do, and that custom levels give no
/// rewards.
class _Empty extends StatelessWidget {
  const _Empty({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final muted = context.bodyMedium.copyWith(
      color: context.color.onSurfaceVariant,
    );
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              LucideIcons.layoutGrid,
              size: 40,
              color: context.color.outline,
            ),
            const SizedBox(height: 12),
            Text(text, textAlign: TextAlign.center, style: muted),
            const SizedBox(height: 8),
            Text(
              context.l10n.createNoRewardsNote,
              textAlign: TextAlign.center,
              style: context.bodySmall.copyWith(
                color: context.color.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
