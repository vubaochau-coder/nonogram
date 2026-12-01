import '../model/nonogram_puzzle.dart';

/// A cell position on a board.
typedef CellPosition = ({int row, int col});

/// A level drawn by a player in the level editor.
///
/// Unlike the bundled levels, it is shared from phone to phone as a QR code
/// (see `CustomLevelCodec`), so every field is checked again on the receiving
/// side (see `CustomLevelRules`).
final class CustomLevel {
  CustomLevel({
    required this.title,
    this.author = '',
    required List<List<int>> solution,
    Set<CellPosition> pinned = const {},
  }) : solution = List.unmodifiable([
         for (final row in solution) List<int>.unmodifiable(row),
       ]),
       pinned = Set.unmodifiable(pinned);

  /// Level name chosen by the creator. Required to save.
  final String title;

  /// Creator name shown to friends; empty when not given.
  final String author;

  /// `solution[row][col]` is 1 for a filled cell, 0 for an empty one.
  final List<List<int>> solution;

  /// Filled cells shown (and locked) from the start, so that a picture that
  /// would need guessing becomes solvable by logic.
  final Set<CellPosition> pinned;

  int get rows => solution.length;

  int get cols => solution.isEmpty ? 0 : solution.first.length;

  List<List<int>> get rowClues => [
    for (final row in solution) NonogramPuzzle.deriveClues(row),
  ];

  List<List<int>> get colClues => [
    for (var c = 0; c < cols; c++)
      NonogramPuzzle.deriveClues([for (final row in solution) row[c]]),
  ];

  /// Solution values of the pinned cells, as the solver expects them.
  Map<CellPosition, int> get pinnedValues => {
    for (final cell in pinned) cell: solution[cell.row][cell.col],
  };

  CustomLevel copyWith({
    String? title,
    String? author,
    Set<CellPosition>? pinned,
  }) {
    return CustomLevel(
      title: title ?? this.title,
      author: author ?? this.author,
      solution: solution,
      pinned: pinned ?? this.pinned,
    );
  }
}
