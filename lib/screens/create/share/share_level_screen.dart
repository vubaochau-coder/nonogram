import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gal/gal.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/core/toast_utils.dart';
import 'package:nonogram/data/custom_levels/custom_level_play.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:provider/provider.dart';

import 'level_qr_card_widget.dart';

/// Shows the QR code of a checked own level, to scan from this screen or
/// from the saved image.
class ShareLevelScreen extends StatefulWidget {
  const ShareLevelScreen({
    super.key,
    required this.entryId,
    this.justSaved = false,
  });

  final String entryId;

  /// Opened right after checking and saving in the editor.
  final bool justSaved;

  @override
  State<ShareLevelScreen> createState() => _ShareLevelScreenState();
}

class _ShareLevelScreenState extends State<ShareLevelScreen> {
  final _cardKey = GlobalKey();
  bool _saving = false;

  Future<void> _saveImage() async {
    final l10n = context.l10n;
    setState(() => _saving = true);
    try {
      final boundary =
          _cardKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      await Gal.putImageBytes(
        png!.buffer.asUint8List(),
        name: 'pixel_nonogram_${widget.entryId}',
      );
      ToastUtils.success(title: l10n.createQrSaved);
    } catch (_) {
      ToastUtils.error(title: l10n.createQrSaveFailed);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = context.read<CustomLevelRepository>();
    final entry = repository.byId(widget.entryId);
    if (entry == null) return const Scaffold();
    final puzzle = CustomLevelPlay.puzzleOf(entry);
    final meta = [
      '${puzzle.cols}×${puzzle.rows}',
      l10n.nonogramDashboardDifficulty(puzzle.difficulty),
      if (puzzle.author.isNotEmpty) l10n.createBy(puzzle.author),
    ].join(' · ');

    return Scaffold(
      appBar: AppBar(title: Text(l10n.createShareTitle)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                children: [
                  if (widget.justSaved)
                    _SavedBanner(text: l10n.createShareSaved),
                  const SizedBox(height: 12),
                  RepaintBoundary(
                    key: _cardKey,
                    child: LevelQrCardWidget(
                      code: repository.shareCode(entry),
                      title: puzzle.title,
                      meta: meta,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.createShareHowTo,
                    textAlign: TextAlign.center,
                    style: context.bodyMedium.copyWith(
                      color: context.color.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            _buttons(context),
          ],
        ),
      ),
    );
  }

  Widget _buttons(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              key: const ValueKey('share-save-image'),
              onPressed: _saving ? null : _saveImage,
              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
              icon: const Icon(LucideIcons.download, size: 18),
              label: Text(l10n.createSaveQrImage),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: FilledButton(
              key: const ValueKey('share-done'),
              onPressed: () => Navigator.of(context).maybePop(),
              style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
              child: Text(l10n.createDone),
            ),
          ),
        ],
      ),
    );
  }
}

class _SavedBanner extends StatelessWidget {
  const _SavedBanner({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final success = context.gameColors.success;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: success.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Icon(LucideIcons.check, size: 18, color: success),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: context.labelLarge.copyWith(color: success),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
