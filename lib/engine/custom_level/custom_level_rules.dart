import 'dart:convert';

import 'custom_level.dart';
import 'custom_level_solvability.dart';

/// A rule a custom level breaks (see `docs/custom_levels.md`).
enum CustomLevelIssue {
  /// A side is shorter than [CustomLevelRules.minSize], or nothing is drawn.
  tooSmall,

  /// A side is longer than [CustomLevelRules.maxSize].
  tooLarge,

  /// Rows of different lengths, or values other than 0 and 1.
  malformedSolution,

  /// The title is empty or only spaces.
  missingTitle,

  /// The title is over [CustomLevelRules.maxTitleChars] characters (or
  /// [CustomLevelRules.maxTitleBytes] bytes).
  titleTooLong,

  /// The author is over [CustomLevelRules.maxAuthorChars] characters (or
  /// [CustomLevelRules.maxAuthorBytes] bytes).
  authorTooLong,

  /// The title or author holds control characters (line breaks, tabs…).
  invalidCharacters,

  /// More pinned cells than [CustomLevelRules.maxPinsFor] allows.
  tooManyPins,

  /// A pinned cell is outside the board or not a filled cell.
  invalidPin,

  /// Row/column deduction cannot finish: players would have to guess.
  notSolvableByLogic,
}

/// Limits of a custom level and the checks behind them.
///
/// The limits keep the worst case code within QR version 25 at error
/// correction level H (see `CustomLevelCodec.maxCodeLength`).
abstract final class CustomLevelRules {
  static const minSize = 5;
  static const maxSize = 50;
  static const maxTitleChars = 24;
  static const maxAuthorChars = 16;

  /// Byte caps (UTF-8) that bound the code size whatever the characters:
  /// three bytes per character covers Vietnamese and every other BMP script.
  static const maxTitleBytes = maxTitleChars * 3;
  static const maxAuthorBytes = maxAuthorChars * 3;

  static const maxPins = 20;
  static const maxPinRatio = 0.05;

  /// Most pinned cells a [rows] × [cols] level may have.
  static int maxPinsFor(int rows, int cols) {
    final byRatio = (rows * cols * maxPinRatio).floor();
    return byRatio < maxPins ? byRatio : maxPins;
  }

  /// Cheap checks that need no solving: size, shape, names and pins.
  static List<CustomLevelIssue> structureIssues(CustomLevel level) {
    final issues = <CustomLevelIssue>[];
    final rows = level.rows;
    final cols = level.cols;
    if (rows < minSize || cols < minSize) issues.add(CustomLevelIssue.tooSmall);
    if (rows > maxSize || cols > maxSize) issues.add(CustomLevelIssue.tooLarge);
    issues.addAll(_textIssues(level));
    if (!_isWellFormed(level.solution)) {
      // Pins cannot be checked against rows of the wrong length.
      return issues..add(CustomLevelIssue.malformedSolution);
    }
    issues.addAll(_pinIssues(level));
    return issues;
  }

  /// Every rule, logic solvability included. Solvability is only checked
  /// once the structure is valid, since it is the slow part.
  static List<CustomLevelIssue> allIssues(
    CustomLevel level, {
    CustomLevelSolvability solvability = const CustomLevelSolvability(),
  }) {
    final issues = structureIssues(level);
    if (issues.isNotEmpty) return issues;
    final report = solvability.analyze(level.solution, pinned: level.pinned);
    return [if (!report.solvableByLogic) CustomLevelIssue.notSolvableByLogic];
  }

  /// Number of user-visible characters, as the name fields count them.
  static int charCount(String text) => text.runes.length;

  static bool _isWellFormed(List<List<int>> solution) {
    if (solution.isEmpty) return true;
    final cols = solution.first.length;
    return solution.every(
      (row) => row.length == cols && row.every((v) => v == 0 || v == 1),
    );
  }

  static List<CustomLevelIssue> _textIssues(CustomLevel level) {
    final title = level.title;
    final author = level.author;
    return [
      if (title.trim().isEmpty) CustomLevelIssue.missingTitle,
      if (_tooLong(title, maxTitleChars, maxTitleBytes))
        CustomLevelIssue.titleTooLong,
      if (_tooLong(author, maxAuthorChars, maxAuthorBytes))
        CustomLevelIssue.authorTooLong,
      if (_hasControl(title) || _hasControl(author))
        CustomLevelIssue.invalidCharacters,
    ];
  }

  static bool _tooLong(String text, int maxChars, int maxBytes) =>
      charCount(text) > maxChars || utf8.encode(text).length > maxBytes;

  static bool _hasControl(String text) =>
      text.runes.any((r) => r < 0x20 || (r >= 0x7f && r < 0xa0));

  static List<CustomLevelIssue> _pinIssues(CustomLevel level) {
    final pins = level.pinned;
    final valid = pins.every(
      (p) =>
          p.row >= 0 &&
          p.row < level.rows &&
          p.col >= 0 &&
          p.col < level.cols &&
          level.solution[p.row][p.col] == 1,
    );
    return [
      if (pins.length > maxPinsFor(level.rows, level.cols))
        CustomLevelIssue.tooManyPins,
      if (!valid) CustomLevelIssue.invalidPin,
    ];
  }
}
