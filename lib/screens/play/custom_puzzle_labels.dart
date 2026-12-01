import 'package:flutter/widgets.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/engine/model/nonogram_puzzle.dart';

/// Labels that differ between campaign levels and custom levels.
///
/// A custom level (see `CustomLevelPlay`) has level number 0: it has no
/// place in the campaign, so it is named by its creator instead.
extension CustomPuzzleLabels on NonogramPuzzle {
  bool get isCustom => level == 0;
}

/// "Level 12", or "By An" / "Custom level" for a custom level.
String puzzleLevelLabel(
  BuildContext context,
  NonogramPuzzle? puzzle,
  int level,
) {
  final l10n = context.l10n;
  if (puzzle == null || !puzzle.isCustom) {
    return l10n.nonogramDashboardContinueLevel(level);
  }
  return puzzle.author.isEmpty
      ? l10n.createLevelGeneric
      : l10n.createLevelBy(puzzle.author);
}

/// Message under the title of the completion screen.
String puzzleCompletionMessage(BuildContext context, NonogramPuzzle puzzle) =>
    puzzle.isCustom
    ? context.l10n.createSolvedMessage
    : context.l10n.nonogramPlayCompletionMessage(puzzle.level);

/// Label of the main completion button: next level, or back to Create.
String puzzleNextLabel(BuildContext context, NonogramPuzzle puzzle) =>
    puzzle.isCustom
    ? context.l10n.createBackToHub
    : context.l10n.nonogramPlayActionNextLevelFixed;
