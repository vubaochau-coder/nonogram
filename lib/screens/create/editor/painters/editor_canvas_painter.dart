import 'dart:math';

import 'package:flutter/material.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';
import 'package:nonogram/screens/play/celebration/solve_celebration.dart';

import '../level_editor_controller.dart';

/// Colors of the editor canvas, taken from the theme.
typedef EditorCanvasColors = ({
  Color insideCell,
  Color line,
  Color filled,
  Color pinned,
  Color guess,
  Color label,
  Color onLabel,
});

/// Draws the visible part of the unbounded editor canvas.
///
/// Cells inside the drawing's bounding box (the future level) are lit,
/// the rest of the canvas is a faint grid. Work is bounded by the screen,
/// not by the canvas: only visible rows, columns and cells are drawn.
class EditorCanvasPainter extends CustomPainter {
  EditorCanvasPainter({
    required this.controller,
    required this.cellSize,
    required this.origin,
    required this.colors,
    required this.sizeLabelStyle,
    this.guessCells = const {},
    this.wave,
  }) : super(repaint: Listenable.merge([controller, ?wave]));

  final LevelEditorController controller;
  final double cellSize;

  /// Screen position of the top-left corner of canvas cell (0, 0).
  final Offset origin;
  final EditorCanvasColors colors;
  final TextStyle sizeLabelStyle;

  /// Cells to outline as "needs guessing", in canvas coordinates.
  final Set<CellPosition> guessCells;

  /// Repeating 0..1 progress of the checking wave; null when not checking.
  final Animation<double>? wave;

  /// Checking lifts cells less than the solve celebration (16%).
  static const _waveScale = 0.07;

  Rect _cellRect(int row, int col) => Rect.fromLTWH(
    origin.dx + col * cellSize,
    origin.dy + row * cellSize,
    cellSize,
    cellSize,
  );

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = controller.bounds;
    final paint = Paint();
    if (bounds != null) {
      paint.color = colors.insideCell;
      canvas.drawRect(_boxRect(bounds), paint);
    }
    _paintGrid(canvas, size, bounds);
    final visible = (Offset.zero & size).inflate(cellSize);
    _paintFilled(canvas, visible, bounds);
    _paintGuesses(canvas, visible);
    if (bounds != null) _paintSizeLabel(canvas, bounds);
  }

  Rect _boxRect(CanvasBounds b) =>
      _cellRect(b.top, b.left).expandToInclude(_cellRect(b.bottom, b.right));

  void _paintGrid(Canvas canvas, Size size, CanvasBounds? bounds) {
    if (cellSize < 6) return;
    final firstCol = ((0 - origin.dx) / cellSize).floor();
    final lastCol = ((size.width - origin.dx) / cellSize).ceil();
    final firstRow = ((0 - origin.dy) / cellSize).floor();
    final lastRow = ((size.height - origin.dy) / cellSize).ceil();
    final faint = Paint()
      ..color = colors.line.withValues(alpha: 0.45)
      ..strokeWidth = 1;
    for (var c = firstCol; c <= lastCol; c++) {
      final x = origin.dx + c * cellSize;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), faint);
    }
    for (var r = firstRow; r <= lastRow; r++) {
      final y = origin.dy + r * cellSize;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), faint);
    }
    if (bounds == null) return;
    // Full-strength lines inside the level, like the play board.
    final box = _boxRect(bounds);
    final strong = Paint()
      ..color = colors.line
      ..strokeWidth = 1;
    for (var c = bounds.left; c <= bounds.right + 1; c++) {
      final x = origin.dx + c * cellSize;
      canvas.drawLine(Offset(x, box.top), Offset(x, box.bottom), strong);
    }
    for (var r = bounds.top; r <= bounds.bottom + 1; r++) {
      final y = origin.dy + r * cellSize;
      canvas.drawLine(Offset(box.left, y), Offset(box.right, y), strong);
    }
  }

  void _paintFilled(Canvas canvas, Rect visible, CanvasBounds? bounds) {
    final t = wave?.value;
    final inset = cellSize >= 12 ? 1.0 : 0.0;
    final fill = Paint()..color = colors.filled;
    final pin = Paint()..color = colors.pinned;
    final shadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.18)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
    for (final cell in controller.filled) {
      var rect = _cellRect(cell.row, cell.col);
      if (!visible.overlaps(rect)) continue;
      rect = rect.deflate(inset);
      if (t != null && bounds != null) {
        final h = _lift(t, cell, bounds);
        if (h > 0.01) {
          rect = Rect.fromCenter(
            center: rect.center.translate(0, -h),
            width: rect.width * (1 + _waveScale * h),
            height: rect.height * (1 + _waveScale * h),
          );
          canvas.drawRect(rect.shift(Offset(0, 1 + h)), shadow);
        }
      }
      canvas.drawRect(rect, controller.pinned.contains(cell) ? pin : fill);
    }
  }

  /// Wave height (0..1) of [cell], same timing as the solve celebration.
  static double _lift(double t, CellPosition cell, CanvasBounds b) {
    final p = SolveWavePainter.cellProgress(
      t: t,
      row: cell.row - b.top,
      col: cell.col - b.left,
      rows: b.bottom - b.top + 1,
      cols: b.right - b.left + 1,
    );
    return SolveWavePainter.lift(p);
  }

  void _paintGuesses(Canvas canvas, Rect visible) {
    if (guessCells.isEmpty) return;
    final tint = Paint()..color = colors.guess.withValues(alpha: 0.28);
    final outline = Paint()
      ..color = colors.guess
      ..style = PaintingStyle.stroke
      ..strokeWidth = max(1.5, cellSize / 10);
    for (final cell in guessCells) {
      final rect = _cellRect(cell.row, cell.col);
      if (!visible.overlaps(rect)) continue;
      canvas.drawRect(rect, tint);
      canvas.drawRect(rect.deflate(outline.strokeWidth / 2), outline);
    }
  }

  void _paintSizeLabel(Canvas canvas, CanvasBounds b) {
    final rows = b.bottom - b.top + 1;
    final cols = b.right - b.left + 1;
    final text = TextPainter(
      text: TextSpan(text: '$cols×$rows', style: sizeLabelStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    final box = _boxRect(b);
    final label = Rect.fromLTWH(
      box.left,
      box.top - text.height - 10,
      text.width + 12,
      text.height + 6,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(label, const Radius.circular(6)),
      Paint()..color = colors.label,
    );
    text.paint(canvas, label.topLeft + const Offset(6, 3));
  }

  @override
  bool shouldRepaint(EditorCanvasPainter old) =>
      old.cellSize != cellSize ||
      old.origin != origin ||
      old.colors != colors ||
      old.guessCells != guessCells ||
      old.wave != wave;
}
