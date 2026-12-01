import '../nonogram_solver.dart';
import 'custom_level.dart';

/// Difficulty of a custom level, on the same 1–10 scale as the bundled ones.
///
/// Port of `difficultyMetrics` in `tools/image_levels/ordering.mjs`: the
/// score mixes board size, how many cells a single row or column settles on
/// the empty board (starting points) and how many full sweeps deduction
/// needs. Bundled levels get their label from their rank in the level list;
/// a custom level has no rank, so [label] maps the score through the score
/// ranges of the bundled labels instead.
abstract final class CustomLevelDifficulty {
  /// Upper score bound of labels 1–9 among the bundled levels (label 10
  /// takes the rest). Re-measure when the bundled levels change.
  static const labelBounds = [
    0.39,
    0.48,
    0.54,
    0.61,
    0.64,
    0.65,
    0.67,
    0.69,
    0.72,
  ];

  /// Score in 0..1 of a level solvable by logic (with its pins).
  static double score(CustomLevel level) {
    final rows = level.rows;
    final cols = level.cols;
    final rowClues = level.rowClues;
    final colClues = level.colClues;
    final grid = List.generate(rows, (_) => List.filled(cols, -1));
    level.pinnedValues.forEach((cell, value) {
      grid[cell.row][cell.col] = value;
    });

    final startRatio = _startCount(grid, rowClues, colClues) / (rows * cols);
    final rounds = _sweepCount(grid, rowClues, colClues);
    final cells = rows * cols;
    return 0.45 * _clamp01((cells - 40) / (530 - 40)) +
        0.35 * _clamp01(1 - startRatio) +
        0.2 * _clamp01((rounds - 1) / 6);
  }

  /// Label 1–10 for [score].
  static int label(double score) {
    final rounded = (score * 100).round() / 100;
    return 1 + labelBounds.where((bound) => rounded > bound).length;
  }

  /// Cells settled by one row or one column alone, from [grid] (pins only).
  static int _startCount(
    List<List<int>> grid,
    List<List<int>> rowClues,
    List<List<int>> colClues,
  ) {
    const solver = NonogramSolver();
    final start = [for (final row in grid) row.map((v) => v != -1).toList()];
    for (var r = 0; r < grid.length; r++) {
      final line = solver.solveLine(grid[r], rowClues[r])!;
      for (var c = 0; c < line.length; c++) {
        if (line[c] != -1) start[r][c] = true;
      }
    }
    for (var c = 0; c < colClues.length; c++) {
      final column = [for (final row in grid) row[c]];
      final line = solver.solveLine(column, colClues[c])!;
      for (var r = 0; r < line.length; r++) {
        if (line[r] != -1) start[r][c] = true;
      }
    }
    return start.expand((row) => row).where((known) => known).length;
  }

  /// Full sweeps (every row, then every column) that change something.
  static int _sweepCount(
    List<List<int>> pinned,
    List<List<int>> rowClues,
    List<List<int>> colClues,
  ) {
    const solver = NonogramSolver();
    final grid = [for (final row in pinned) List<int>.of(row)];
    var rounds = 0;
    for (var changed = true; changed;) {
      changed = false;
      for (var r = 0; r < grid.length; r++) {
        changed =
            _apply(grid[r], solver.solveLine(grid[r], rowClues[r])!) || changed;
      }
      for (var c = 0; c < colClues.length; c++) {
        final column = [for (final row in grid) row[c]];
        final solved = solver.solveLine(column, colClues[c])!;
        if (!_apply(column, solved)) continue;
        changed = true;
        for (var r = 0; r < grid.length; r++) {
          grid[r][c] = column[r];
        }
      }
      if (changed) rounds++;
    }
    return rounds;
  }

  /// Copies [solved] into [line]; whether anything changed.
  static bool _apply(List<int> line, List<int> solved) {
    var changed = false;
    for (var i = 0; i < line.length; i++) {
      if (solved[i] != line[i]) {
        line[i] = solved[i];
        changed = true;
      }
    }
    return changed;
  }

  static double _clamp01(double x) => x < 0 ? 0 : (x > 1 ? 1 : x);
}
