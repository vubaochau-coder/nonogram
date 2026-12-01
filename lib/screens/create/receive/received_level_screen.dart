import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/data/custom_levels/custom_level_play.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:provider/provider.dart';

import '../widgets/hidden_board_widget.dart';

/// A level just scanned from a friend: who made it and how big it is, with
/// the picture hidden until it is solved.
class ReceivedLevelScreen extends StatelessWidget {
  const ReceivedLevelScreen({
    super.key,
    required this.entryId,
    this.alreadyHad = false,
  });

  final String entryId;

  /// The same code was scanned before.
  final bool alreadyHad;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = context.read<CustomLevelRepository>();
    final entry = repository.byId(entryId);
    if (entry == null) return const Scaffold();
    final puzzle = CustomLevelPlay.puzzleOf(entry);
    final author = entry.level.author;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(LucideIcons.x),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                children: [
                  Text(
                    author.isEmpty
                        ? l10n.createReceivedAnon
                        : l10n.createReceivedFrom(author),
                    style: context.labelLarge.copyWith(
                      color: context.color.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(puzzle.title, style: context.headlineSmall),
                  const SizedBox(height: 4),
                  Text(
                    '${puzzle.cols}×${puzzle.rows} · '
                    '${l10n.nonogramDashboardDifficulty(puzzle.difficulty)}',
                    style: context.bodyMedium.copyWith(
                      color: context.color.onSurfaceVariant,
                    ),
                  ),
                  if (alreadyHad) ...[
                    const SizedBox(height: 12),
                    _Note(text: l10n.createAlreadyReceived),
                  ],
                  const SizedBox(height: 20),
                  HiddenBoardWidget(puzzle: puzzle, maxHeight: 320),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: FilledButton.icon(
                key: const ValueKey('received-play'),
                onPressed: () => Navigator.of(context).pushReplacement(
                  CustomPlayIntent(
                    customLevel: CustomLevelPlay(repository, entry),
                  ).route(),
                ),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(54),
                ),
                icon: const Icon(LucideIcons.play, size: 18),
                label: Text(l10n.createPlayNow),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: TextButton(
                onPressed: () => Navigator.of(context).maybePop(),
                style: TextButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: Text(l10n.createLater),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final color = context.gameColors.reward;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(LucideIcons.info, size: 18, color: color),
            const SizedBox(width: 8),
            Expanded(child: Text(text, style: context.bodyMedium)),
          ],
        ),
      ),
    );
  }
}
