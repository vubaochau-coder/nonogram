import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';
import 'package:nonogram/engine/custom_level/custom_level_crop.dart';

/// What a one-finger drag does on the editor canvas. Erasing needs no tool
/// of its own: a pen stroke that starts on a filled cell erases, and
/// [LevelEditorController.clearAll] clears everything.
enum EditorTool { pen, move }

/// Bounding box of the drawing, in canvas cells (inclusive).
typedef CanvasBounds = ({int top, int left, int bottom, int right});

/// Drawing state of the level editor.
///
/// The canvas is unbounded: only filled cells are stored, so memory and
/// work grow with the drawing, never with how far the player scrolls. Row
/// and column counts give the bounding box cheaply after each change.
class LevelEditorController extends ChangeNotifier {
  LevelEditorController({
    Iterable<CellPosition> filled = const [],
    Iterable<CellPosition> pinned = const [],
  }) {
    for (final cell in filled) {
      _add(cell);
    }
    _pinned.addAll(pinned.where(_filled.contains));
  }

  /// Undo keeps at most this many strokes.
  static const maxUndoSteps = 200;

  final Set<CellPosition> _filled = {};
  final Map<int, int> _rowCounts = {};
  final Map<int, int> _colCounts = {};
  final Set<CellPosition> _pinned = {};
  final List<_Stroke> _undo = [];
  final List<_Stroke> _redo = [];
  _Stroke? _stroke;
  bool _dirty = false;

  EditorTool _tool = EditorTool.pen;
  EditorTool get tool => _tool;
  set tool(EditorTool value) {
    if (value == _tool) return;
    _tool = value;
    notifyListeners();
  }

  Set<CellPosition> get filled => _filled;

  /// Pinned cells, in canvas coordinates. A pin goes away when its cell is
  /// erased.
  Set<CellPosition> get pinned => _pinned;

  bool get isEmpty => _filled.isEmpty;

  /// Changed since the last [markSaved].
  bool get isDirty => _dirty;

  bool get canUndo => _undo.isNotEmpty;
  bool get canRedo => _redo.isNotEmpty;

  CanvasBounds? get bounds {
    if (_filled.isEmpty) return null;
    return (
      top: _rowCounts.keys.reduce(min),
      bottom: _rowCounts.keys.reduce(max),
      left: _colCounts.keys.reduce(min),
      right: _colCounts.keys.reduce(max),
    );
  }

  /// Starts a stroke at [cell] with the current tool. With the pen, a
  /// stroke starting on a filled cell erases instead: tapping a filled cell
  /// clears it, dragging from one clears the cells it crosses.
  void beginStroke(CellPosition cell) {
    if (_tool == EditorTool.move) return;
    _stroke = _Stroke(erasing: _filled.contains(cell));
    _paint(cell);
  }

  /// Continues the stroke to [cell], filling the cells in between so fast
  /// drags leave no gaps.
  void extendStroke(CellPosition from, CellPosition to) {
    if (_stroke == null) return;
    for (final cell in _line(from, to)) {
      _paint(cell);
    }
  }

  void endStroke() {
    final stroke = _stroke;
    _stroke = null;
    if (stroke == null || stroke.isEmpty) return;
    _undo.add(stroke);
    if (_undo.length > maxUndoSteps) _undo.removeAt(0);
    _redo.clear();
  }

  void undo() {
    if (_undo.isEmpty) return;
    final stroke = _undo.removeLast();
    stroke.added.forEach(_remove);
    stroke.removed.forEach(_add);
    _pinned.addAll(stroke.removedPins);
    _redo.add(stroke);
    _changed();
  }

  void redo() {
    if (_redo.isEmpty) return;
    final stroke = _redo.removeLast();
    stroke.removed.forEach(_remove);
    stroke.added.forEach(_add);
    _undo.add(stroke);
    _changed();
  }

  /// Clears the whole drawing as one step, so a single undo brings it back
  /// (pins included).
  void clearAll() {
    if (_filled.isEmpty) return;
    _stroke = _Stroke(erasing: true);
    for (final cell in _filled.toList()) {
      _paint(cell);
    }
    endStroke();
  }

  /// Replaces the pins (canvas coordinates), e.g. with suggested ones.
  void setPins(Iterable<CellPosition> pins) {
    _pinned
      ..clear()
      ..addAll(pins.where(_filled.contains));
    _changed();
  }

  void markSaved() {
    _dirty = false;
    notifyListeners();
  }

  /// The drawing cropped to its bounding box, with pins in level
  /// coordinates.
  CustomLevel toLevel({required String title, String author = ''}) {
    final cropped = cropToContent(_filled);
    return CustomLevel(
      title: title,
      author: author,
      solution: cropped.solution,
      pinned: {
        for (final p in _pinned)
          (row: p.row - cropped.top, col: p.col - cropped.left),
      },
    );
  }

  /// Level coordinates (from [toLevel]) back to canvas coordinates.
  CellPosition toCanvas(CellPosition levelCell) {
    final b = bounds!;
    return (row: levelCell.row + b.top, col: levelCell.col + b.left);
  }

  void _paint(CellPosition cell) {
    final stroke = _stroke!;
    if (!stroke.erasing && !_filled.contains(cell)) {
      _add(cell);
      stroke.removed.remove(cell) || stroke.added.add(cell);
      _changed();
    } else if (stroke.erasing && _filled.contains(cell)) {
      if (_pinned.contains(cell)) stroke.removedPins.add(cell);
      _remove(cell);
      stroke.added.remove(cell) || stroke.removed.add(cell);
      _changed();
    }
  }

  void _changed() {
    _dirty = true;
    notifyListeners();
  }

  void _add(CellPosition cell) {
    if (!_filled.add(cell)) return;
    _rowCounts.update(cell.row, (n) => n + 1, ifAbsent: () => 1);
    _colCounts.update(cell.col, (n) => n + 1, ifAbsent: () => 1);
  }

  void _remove(CellPosition cell) {
    if (!_filled.remove(cell)) return;
    _pinned.remove(cell);
    _decrement(_rowCounts, cell.row);
    _decrement(_colCounts, cell.col);
  }

  static void _decrement(Map<int, int> counts, int key) {
    final n = counts[key]! - 1;
    n == 0 ? counts.remove(key) : counts[key] = n;
  }

  /// Cells on the straight line from [a] to [b] (Bresenham), [a] excluded.
  static Iterable<CellPosition> _line(CellPosition a, CellPosition b) sync* {
    var r = a.row, c = a.col;
    final dr = (b.row - r).abs(), dc = (b.col - c).abs();
    final sr = b.row > r ? 1 : -1, sc = b.col > c ? 1 : -1;
    var err = dc - dr;
    while (r != b.row || c != b.col) {
      final e2 = 2 * err;
      if (e2 > -dr) {
        err -= dr;
        c += sc;
      }
      if (e2 < dc) {
        err += dc;
        r += sr;
      }
      yield (row: r, col: c);
    }
  }
}

/// Cells one drag turned on and off, for undo.
class _Stroke {
  _Stroke({required this.erasing});

  /// Clears cells instead of filling them.
  final bool erasing;
  final Set<CellPosition> added = {};
  final Set<CellPosition> removed = {};

  /// Pins lost with the [removed] cells, restored by undo.
  final Set<CellPosition> removedPins = {};

  bool get isEmpty => added.isEmpty && removed.isEmpty;
}
