import 'package:nonogram/engine/custom_level/custom_level.dart';

/// Parses rows like `'0110'` into a solution grid.
List<List<int>> grid(List<String> rows) => [
  for (final row in rows) [for (final ch in row.split('')) ch == '1' ? 1 : 0],
];

/// 10 × 8 cat, solvable by logic without pins.
final catRows = [
  '0100000010',
  '0110000110',
  '0111111110',
  '0101111010',
  '0111111110',
  '0111001110',
  '0011111100',
  '0001111000',
];

/// Cells (4, 0), (4, 2), (5, 0) and (5, 2) can swap without changing any
/// clue, so a player has to guess there. Pinning (4, 2) settles them.
final ambiguousRows = [
  '010010',
  '010110',
  '011101',
  '000111',
  '001010',
  '110011',
];

CustomLevel level(
  List<String> rows, {
  String title = 'Test',
  String author = '',
  Set<CellPosition> pinned = const {},
}) => CustomLevel(
  title: title,
  author: author,
  solution: grid(rows),
  pinned: pinned,
);
