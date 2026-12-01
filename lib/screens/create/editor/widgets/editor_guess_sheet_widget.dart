import 'package:flutter/material.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';

import '../../create_colors.dart';

/// What the player chose on the "needs guessing" sheet.
enum GuessSheetChoice { editPicture, pinAndContinue }

/// Explains that friends would have to guess, and offers to pin cells.
///
/// [pinCount] is the number of cells to pin, or null when no allowed
/// number of pins makes the level solvable (only "Edit picture" then).
Future<GuessSheetChoice?> showEditorGuessSheet(
  BuildContext context, {
  required bool sharing,
  required int? pinCount,
  required int maxPins,
}) {
  return showModalBottomSheet<GuessSheetChoice>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    // Keep the outlined cells visible above the sheet.
    barrierColor: Colors.black.withValues(alpha: 0.12),
    builder: (_) => EditorGuessSheetWidget(
      sharing: sharing,
      pinCount: pinCount,
      maxPins: maxPins,
    ),
  );
}

class EditorGuessSheetWidget extends StatelessWidget {
  const EditorGuessSheetWidget({
    super.key,
    required this.sharing,
    required this.pinCount,
    required this.maxPins,
  });

  /// Opened by "Chia sẻ" (pinning goes on to share) rather than by
  /// "Kiểm tra" (pinning only marks the cells).
  final bool sharing;
  final int? pinCount;
  final int maxPins;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final count = pinCount;
    final muted = context.bodyMedium.copyWith(
      color: context.color.onSurfaceVariant,
    );
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              sharing ? l10n.createGuessTitle : l10n.createGuessCheckTitle,
              style: context.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              count == null
                  ? l10n.createCannotPin
                  : l10n.createGuessBody(count),
              style: muted,
            ),
            const SizedBox(height: 12),
            _Legend(showPin: count != null),
            const SizedBox(height: 16),
            _buttons(context, count),
            const SizedBox(height: 8),
            Center(
              child: Text(
                l10n.createPinLimit(maxPins),
                style: context.bodySmall.copyWith(
                  color: context.color.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buttons(BuildContext context, int? count) {
    final l10n = context.l10n;
    void pick(GuessSheetChoice choice) => Navigator.of(context).pop(choice);
    final edit = OutlinedButton(
      key: const ValueKey('editor-guess-edit'),
      onPressed: () => pick(GuessSheetChoice.editPicture),
      style: OutlinedButton.styleFrom(minimumSize: const Size(0, 50)),
      child: Text(l10n.createEditPicture),
    );
    if (count == null) return SizedBox(width: double.infinity, child: edit);
    return Row(
      children: [
        Expanded(child: edit),
        const SizedBox(width: 10),
        Expanded(
          child: FilledButton(
            key: const ValueKey('editor-guess-pin'),
            onPressed: () => pick(GuessSheetChoice.pinAndContinue),
            style: FilledButton.styleFrom(minimumSize: const Size(0, 50)),
            child: Text(
              sharing ? l10n.createPinAndContinue : l10n.createPinCells,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.showPin});

  final bool showPin;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget item(Color fill, Color border, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: fill,
            border: Border.all(color: border, width: 2),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: context.bodySmall),
      ],
    );
    final guess = context.gameColors.reward;
    return Wrap(
      spacing: 16,
      runSpacing: 6,
      children: [
        item(guess.withValues(alpha: 0.28), guess, l10n.createGuessLegend),
        if (showPin)
          item(CreateColors.pin, CreateColors.pin, l10n.createPinLegend),
      ],
    );
  }
}
