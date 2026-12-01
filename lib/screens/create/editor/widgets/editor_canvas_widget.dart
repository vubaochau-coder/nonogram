import 'dart:math';

import 'package:flutter/material.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';

import '../../create_colors.dart';
import '../level_editor_controller.dart';
import '../painters/editor_canvas_painter.dart';

/// The unbounded drawing canvas of the level editor.
///
/// One finger draws or erases (or moves, with the move tool); two fingers
/// always move and zoom.
class EditorCanvasWidget extends StatefulWidget {
  const EditorCanvasWidget({
    super.key,
    required this.controller,
    this.enabled = true,
    this.guessCells = const {},
    this.wave,
  });

  final LevelEditorController controller;

  /// False while the level is being checked: the picture must not change.
  final bool enabled;
  final Set<CellPosition> guessCells;
  final Animation<double>? wave;

  /// Cell size at 100% zoom.
  static const baseCellSize = 26.0;
  static const minCellSize = 4.0;
  static const maxCellSize = 72.0;

  @override
  State<EditorCanvasWidget> createState() => _EditorCanvasWidgetState();
}

class _EditorCanvasWidgetState extends State<EditorCanvasWidget> {
  double _cellSize = EditorCanvasWidget.baseCellSize;
  Offset? _origin;

  // Gesture in progress.
  bool _drawing = false;
  CellPosition? _lastCell;
  double _startCellSize = 0;
  Offset _startFocal = Offset.zero;
  Offset _startOrigin = Offset.zero;

  LevelEditorController get _controller => widget.controller;

  /// Puts the drawing (or canvas cell 0, 0) in the middle of [size].
  Offset _initialOrigin(Size size) {
    final b = _controller.bounds;
    final centerRow = b == null ? 0.5 : (b.top + b.bottom + 1) / 2;
    final centerCol = b == null ? 0.5 : (b.left + b.right + 1) / 2;
    if (b != null) {
      final cells = max(b.bottom - b.top + 1, b.right - b.left + 1);
      final fit = size.shortestSide * 0.8 / cells;
      _cellSize = fit.clamp(
        EditorCanvasWidget.minCellSize,
        EditorCanvasWidget.baseCellSize * 1.4,
      );
    }
    return size.center(Offset.zero) -
        Offset(centerCol * _cellSize, centerRow * _cellSize);
  }

  CellPosition _cellAt(Offset local) {
    final p = (local - _origin!) / _cellSize;
    return (row: p.dy.floor(), col: p.dx.floor());
  }

  void _onTapUp(TapUpDetails details) {
    if (!widget.enabled || _controller.tool == EditorTool.move) return;
    _controller
      ..beginStroke(_cellAt(details.localPosition))
      ..endStroke();
  }

  void _onScaleStart(ScaleStartDetails details) {
    if (!widget.enabled) return;
    _drawing = details.pointerCount == 1 && _controller.tool != EditorTool.move;
    if (_drawing) {
      _lastCell = _cellAt(details.localFocalPoint);
      _controller.beginStroke(_lastCell!);
      return;
    }
    _startMove(details.localFocalPoint);
  }

  void _startMove(Offset focal) {
    _startCellSize = _cellSize;
    _startFocal = focal;
    _startOrigin = _origin!;
  }

  void _onScaleUpdate(ScaleUpdateDetails details) {
    if (!widget.enabled) return;
    if (_drawing && details.pointerCount > 1) {
      // A second finger landed: stop drawing and move instead.
      _drawing = false;
      _controller.endStroke();
      _startMove(details.localFocalPoint);
    }
    if (_drawing) {
      final cell = _cellAt(details.localFocalPoint);
      if (cell != _lastCell) _controller.extendStroke(_lastCell!, cell);
      _lastCell = cell;
      return;
    }
    final size = (_startCellSize * details.scale).clamp(
      EditorCanvasWidget.minCellSize,
      EditorCanvasWidget.maxCellSize,
    );
    final ratio = size / _startCellSize;
    setState(() {
      _cellSize = size;
      _origin = details.localFocalPoint - (_startFocal - _startOrigin) * ratio;
    });
  }

  void _onScaleEnd(ScaleEndDetails details) {
    if (_drawing) _controller.endStroke();
    _drawing = false;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.color;
    final colors = (
      insideCell: scheme.surfaceContainerLowest,
      line: scheme.outlineVariant,
      filled: scheme.onSurface,
      pinned: CreateColors.pin,
      guess: context.gameColors.reward,
      label: scheme.onSurfaceVariant,
      onLabel: scheme.surface,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        _origin ??= _initialOrigin(constraints.biggest);
        return Stack(
          fit: StackFit.expand,
          children: [
            GestureDetector(
              key: const ValueKey('editor-canvas'),
              behavior: HitTestBehavior.opaque,
              onTapUp: _onTapUp,
              onScaleStart: _onScaleStart,
              onScaleUpdate: _onScaleUpdate,
              onScaleEnd: _onScaleEnd,
              child: CustomPaint(
                painter: EditorCanvasPainter(
                  controller: _controller,
                  cellSize: _cellSize,
                  origin: _origin!,
                  colors: colors,
                  sizeLabelStyle: context.labelMedium.copyWith(
                    color: colors.onLabel,
                    fontWeight: FontWeight.w800,
                  ),
                  guessCells: widget.guessCells,
                  wave: widget.wave,
                ),
              ),
            ),
            Positioned(right: 12, bottom: 12, child: _zoomLabel(context)),
          ],
        );
      },
    );
  }

  Widget _zoomLabel(BuildContext context) {
    final percent = (_cellSize / EditorCanvasWidget.baseCellSize * 100).round();
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.color.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: context.gameColors.cardBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Text(
          '$percent%',
          style: context.labelMedium.copyWith(
            color: context.color.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
