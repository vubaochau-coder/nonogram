import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/data/custom_levels/custom_level_play.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:provider/provider.dart';

import 'widgets/confirm_delete_dialog_widget.dart';
import 'widgets/create_level_tile_widget.dart';

/// "Sáng tạo": draw a new level, scan a friend's, and the lists of own
/// ("Của tôi") and received ("Nhận được") levels.
class CreateHubScreen extends StatefulWidget {
  const CreateHubScreen({super.key});

  @override
  State<CreateHubScreen> createState() => _CreateHubScreenState();
}

class _CreateHubScreenState extends State<CreateHubScreen> {
  late final _repository = context.read<CustomLevelRepository>();
  StreamSubscription<void>? _changes;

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
        appBar: AppBar(title: Text(l10n.createTitle)),
        body: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverToBoxAdapter(child: _Actions()),
            SliverToBoxAdapter(
              child: TabBar(
                tabs: [
                  Tab(text: l10n.createTabMine(mine.length)),
                  Tab(text: l10n.createTabReceived(received.length)),
                ],
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _list(
                context,
                mine,
                note: mine.isEmpty ? l10n.createEmptyMine : l10n.createMineNote,
              ),
              _list(
                context,
                received,
                note: received.isEmpty
                    ? l10n.createEmptyReceived
                    : l10n.createReceivedNote,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static bool _isNew(CustomLevelEntry e) =>
      e.status == CustomLevelStatus.unplayed;

  Widget _list(
    BuildContext context,
    List<CustomLevelEntry> entries, {
    required String note,
  }) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        for (final entry in entries) ...[
          _tile(context, entry),
          const SizedBox(height: 10),
        ],
        _Note(text: note),
        _Note(text: context.l10n.createNoRewardsNote),
      ],
    );
  }

  Widget _tile(BuildContext context, CustomLevelEntry entry) {
    final l10n = context.l10n;
    final level = entry.level;
    final own = entry.origin == CustomLevelOrigin.mine;
    final size = '${level.cols}×${level.rows}';
    final subtitle = own || level.author.isEmpty
        ? size
        : '${l10n.createFrom(level.author)} · $size';
    void play() => context.navigate(
      CustomPlayIntent(customLevel: CustomLevelPlay(_repository, entry)),
    );
    return CreateLevelTileWidget(
      key: ValueKey('create-tile-${entry.id}'),
      entry: entry,
      subtitle: subtitle,
      onTap: own
          ? () => context.navigate(LevelEditorIntent(entryId: entry.id))
          : play,
      onLongPress: () async {
        if (await confirmDelete(context, level.title)) {
          await _repository.delete(entry.id);
        }
      },
      trailing: own
          ? (entry.checked ? _shareButton(context, entry) : null)
          : CreatePlayButton(
              onPressed: play,
              replay: entry.status == CustomLevelStatus.solved,
            ),
    );
  }

  Widget _shareButton(BuildContext context, CustomLevelEntry entry) {
    return IconButton.filledTonal(
      key: ValueKey('create-share-${entry.id}'),
      tooltip: context.l10n.createShareAction,
      onPressed: () => context.navigate(ShareLevelIntent(entryId: entry.id)),
      icon: const Icon(LucideIcons.share2, size: 20),
    );
  }
}

class _Actions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.color;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Column(
        children: [
          Material(
            color: scheme.primary,
            borderRadius: BorderRadius.circular(18),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              key: const ValueKey('create-new-level'),
              onTap: () => context.navigate(const LevelEditorIntent()),
              contentPadding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              leading: Icon(
                LucideIcons.plus,
                color: scheme.onPrimary,
                size: 28,
              ),
              title: Text(
                l10n.createNewLevel,
                style: context.titleMedium.copyWith(color: scheme.onPrimary),
              ),
              subtitle: Text(
                l10n.createNewLevelHint,
                style: context.bodySmall.copyWith(color: scheme.onPrimary),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Material(
            color: scheme.surfaceContainerLowest,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: context.gameColors.cardBorder),
            ),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              key: const ValueKey('create-scan'),
              onTap: () => context.navigate(const ScanLevelIntent()),
              leading: Icon(LucideIcons.scanLine, color: scheme.primary),
              title: Text(l10n.createScanQr, style: context.titleSmall),
              trailing: const Icon(LucideIcons.chevronRight),
            ),
          ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: context.bodySmall.copyWith(
          color: context.color.onSurfaceVariant,
        ),
      ),
    );
  }
}
