import '../nonogram_solver.dart';
import 'custom_level.dart';

/// How far row/column deduction gets on a custom level.
final class SolvabilityReport {
  const SolvabilityReport(this.undetermined);

  /// Cells deduction cannot settle: a player would have to guess there.
  final Set<CellPosition> undetermined;

  bool get solvableByLogic => undetermined.isEmpty;
}

/// Checks custom levels for logic solvability and suggests pinned cells.
final class CustomLevelSolvability {
  const CustomLevelSolvability([this.solver = const NonogramSolver()]);

  final NonogramSolver solver;

  /// Pins tried per step of [suggestPins]. Trying every undetermined cell
  /// of a noisy 50 × 50 picture takes tens of seconds; a spread sample
  /// keeps it to a few seconds and finds nearly as good pins.
  static const maxCandidatesPerPin = 200;

  /// Runs deduction from the empty board plus the pinned cells.
  SolvabilityReport analyze(
    List<List<int>> solution, {
    Set<CellPosition> pinned = const {},
  }) {
    final grid = _deduce(solution, pinned);
    return SolvabilityReport(_unknownCells(grid));
  }

  /// Picks filled cells to pin, one at a time, each time the one that lets
  /// deduction settle the most cells, until the level is solvable by logic.
  ///
  /// Starts from [pinned] (kept in the result). Returns `null` when more than
  /// [maxPins] pins in total would be needed.
  Set<CellPosition>? suggestPins(
    List<List<int>> solution, {
    required int maxPins,
    Set<CellPosition> pinned = const {},
  }) {
    final pins = {...pinned};
    final clues = _clues(solution);
    var grid = _deduce(solution, pins);
    while (_unknownCells(grid).isNotEmpty) {
      if (pins.length >= maxPins) return null;
      final best = _bestPin(solution, grid, clues);
      if (best == null) return null;
      pins.add(best.cell);
      grid = best.grid;
    }
    return pins;
  }

  /// Tries undetermined filled cells as pins. Deduction only gains
  /// from a pin, so each try continues from the current [grid] instead of
  /// starting over.
  ({CellPosition cell, List<List<int>> grid})? _bestPin(
    List<List<int>> solution,
    List<List<int>> grid,
    _Clues clues,
  ) {
    ({CellPosition cell, List<List<int>> grid})? best;
    var bestKnown = -1;
    for (final cell in _candidates(solution, grid)) {
      final next = [for (final row in grid) List<int>.of(row)];
      next[cell.row][cell.col] = 1;
      solver.continueByLogic(next, rowClues: clues.rows, colClues: clues.cols);
      final known = _knownCount(next);
      if (known > bestKnown) {
        bestKnown = known;
        best = (cell: cell, grid: next);
      }
    }
    return best;
  }

  /// Undetermined filled cells, spread evenly down to
  /// [maxCandidatesPerPin] so that a hopeless picture fails fast.
  static List<CellPosition> _candidates(
    List<List<int>> solution,
    List<List<int>> grid,
  ) {
    final cells = [
      for (final cell in _unknownCells(grid))
        if (solution[cell.row][cell.col] == 1) cell,
    ];
    if (cells.length <= maxCandidatesPerPin) return cells;
    final step = cells.length / maxCandidatesPerPin;
    return [
      for (var i = 0; i < maxCandidatesPerPin; i++) cells[(i * step).floor()],
    ];
  }

  List<List<int>> _deduce(List<List<int>> solution, Set<CellPosition> pins) {
    final clues = _clues(solution);
    final grid = solver.solveByLogic(
      rowClues: clues.rows,
      colClues: clues.cols,
      fixedCells: {for (final p in pins) p: solution[p.row][p.col]},
    );
    // The clues come from a real solution, so they never contradict.
    return grid!;
  }

  _Clues _clues(List<List<int>> solution) {
    final level = CustomLevel(title: '', solution: solution);
    return (rows: level.rowClues, cols: level.colClues);
  }

  static Set<CellPosition> _unknownCells(List<List<int>> grid) => {
    for (var r = 0; r < grid.length; r++)
      for (var c = 0; c < grid[r].length; c++)
        if (grid[r][c] == -1) (row: r, col: c),
  };

  static int _knownCount(List<List<int>> grid) {
    var count = 0;
    for (final row in grid) {
      for (final value in row) {
        if (value != -1) count++;
      }
    }
    return count;
  }
}

typedef _Clues = ({List<List<int>> rows, List<List<int>> cols});
