import 'package:flutter/foundation.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';
import 'package:nonogram/engine/custom_level/custom_level_solvability.dart';

/// Result of checking a level before sharing it.
final class LevelCheckResult {
  const LevelCheckResult({
    this.issues = const [],
    this.undetermined = const {},
    this.suggestedPins,
  });

  /// Broken rules other than solvability (size, name...).
  final List<CustomLevelIssue> issues;

  /// Cells players would have to guess, in level coordinates. Empty when
  /// the level is solvable by logic.
  final Set<CellPosition> undetermined;

  /// Pins (existing ones included) that make it solvable, or null when the
  /// allowed number of pins is not enough.
  final Set<CellPosition>? suggestedPins;

  bool get passes => issues.isEmpty && undetermined.isEmpty;
}

/// Checks [level] off the UI thread: solving a 50 × 50 picture and looking
/// for pins can take seconds.
Future<LevelCheckResult> checkLevelForSharing(CustomLevel level) =>
    compute(checkLevelSync, level);

/// The check itself, also used directly by tests.
LevelCheckResult checkLevelSync(CustomLevel level) {
  final issues = CustomLevelRules.structureIssues(level);
  if (issues.isNotEmpty) return LevelCheckResult(issues: issues);
  const solvability = CustomLevelSolvability();
  final report = solvability.analyze(level.solution, pinned: level.pinned);
  if (report.solvableByLogic) return const LevelCheckResult();
  return LevelCheckResult(
    undetermined: report.undetermined,
    suggestedPins: solvability.suggestPins(
      level.solution,
      maxPins: CustomLevelRules.maxPinsFor(level.rows, level.cols),
      pinned: level.pinned,
    ),
  );
}
