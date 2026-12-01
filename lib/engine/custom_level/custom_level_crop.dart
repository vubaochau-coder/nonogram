import 'custom_level.dart';

/// The smallest grid holding every filled cell of the editor canvas.
///
/// The editor canvas is unbounded, so its cells can have any coordinates,
/// negative ones included. [top] and [left] give where the grid's first
/// cell sits on the canvas.
typedef CroppedDrawing = ({List<List<int>> solution, int top, int left});

/// Crops a drawing to the bounding box of its [filled] cells.
///
/// Returns an empty solution (0 × 0) when nothing is filled.
CroppedDrawing cropToContent(Iterable<CellPosition> filled) {
  if (filled.isEmpty) return (solution: const [], top: 0, left: 0);
  var top = filled.first.row, bottom = top;
  var left = filled.first.col, right = left;
  for (final cell in filled) {
    if (cell.row < top) top = cell.row;
    if (cell.row > bottom) bottom = cell.row;
    if (cell.col < left) left = cell.col;
    if (cell.col > right) right = cell.col;
  }
  final solution = List.generate(
    bottom - top + 1,
    (_) => List.filled(right - left + 1, 0),
  );
  for (final cell in filled) {
    solution[cell.row - top][cell.col - left] = 1;
  }
  return (solution: solution, top: top, left: left);
}
