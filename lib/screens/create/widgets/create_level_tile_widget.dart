import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:nonogram/widgets/nonogram_pixel_art.dart';

import '../create_colors.dart';

/// One custom level in the Create lists, as Pixel Akari's tiles: the
/// picture, the name, a details line and the status, with a QR button on a
/// level of mine that can be shared.
///
/// The picture of a received level stays hidden ("?") until it is solved.
class CreateLevelTileWidget extends StatelessWidget {
  const CreateLevelTileWidget({
    super.key,
    required this.entry,
    required this.details,
    required this.onTap,
    required this.onLongPress,
    this.onShare,
  });

  final CustomLevelEntry entry;

  /// "size · difficulty · author".
  final String details;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  /// Opens the QR code; no button when null.
  final VoidCallback? onShare;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.color.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: context.gameColors.cardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
          child: Row(
            children: [
              _Thumbnail(entry: entry),
              const SizedBox(width: 12),
              Expanded(child: _texts(context)),
              if (onShare != null)
                IconButton(
                  key: ValueKey('create-share-${entry.id}'),
                  tooltip: context.l10n.createShareAction,
                  onPressed: onShare,
                  icon: const Icon(LucideIcons.qrCode),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _texts(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          entry.level.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.titleSmall.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 2),
        Text(
          details,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.bodySmall.copyWith(
            color: context.color.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 6),
        _StatusChip(status: entry.status),
      ],
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.entry});

  final CustomLevelEntry entry;

  @override
  Widget build(BuildContext context) {
    final level = entry.level;
    final hidden =
        entry.origin == CustomLevelOrigin.received &&
        entry.status != CustomLevelStatus.solved;
    final box = Container(
      width: 56,
      height: 56,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: hidden
            ? context.gameColors.clueBackground
            : context.color.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: hidden
          ? _HiddenPicture(cols: level.cols, rows: level.rows)
          : NonogramPixelArt.fromSolution(
              solution: level.solution,
              color: context.color.onSurface,
            ),
    );
    if (entry.status != CustomLevelStatus.unplayed) return box;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        box,
        const Positioned(right: -3, top: -3, child: _NewDot()),
      ],
    );
  }
}

/// "?" with the board size, for a received level not solved yet.
class _HiddenPicture extends StatelessWidget {
  const _HiddenPicture({required this.cols, required this.rows});

  final int cols;
  final int rows;

  @override
  Widget build(BuildContext context) {
    final color = context.color.primary;
    return FittedBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('?', style: context.titleLarge.copyWith(color: color)),
          Text('$cols×$rows', style: context.labelSmall.copyWith(color: color)),
        ],
      ),
    );
  }
}

/// Orange dot on a level never opened.
class _NewDot extends StatelessWidget {
  const _NewDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: CreateColors.pin,
        shape: BoxShape.circle,
        border: Border.all(
          color: context.color.surfaceContainerLowest,
          width: 2,
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final CustomLevelStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.color;
    final success = context.gameColors.success;
    final (label, color) = switch (status) {
      CustomLevelStatus.draft => (
        l10n.createStatusDraft,
        scheme.onSurfaceVariant,
      ),
      CustomLevelStatus.checked => (l10n.createStatusChecked, success),
      CustomLevelStatus.unplayed => (l10n.createStatusNew, CreateColors.pin),
      CustomLevelStatus.playing => (l10n.createStatusPlaying, scheme.primary),
      CustomLevelStatus.solved => (l10n.createStatusSolved, success),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: context.labelSmall.copyWith(
          color: color,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
