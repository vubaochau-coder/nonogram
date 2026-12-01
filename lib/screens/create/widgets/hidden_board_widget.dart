import 'package:flutter/material.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/engine/model/nonogram_puzzle.dart';

/// The empty board of a level, with only its pinned cells shown: what the
/// player sees when the game starts, without giving the picture away.
class HiddenBoardWidget extends StatelessWidget {
  const HiddenBoardWidget({
    super.key,
    required this.puzzle,
    required this.maxHeight,
  });

  final NonogramPuzzle puzzle;
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cell = [
          constraints.maxWidth / puzzle.cols,
          maxHeight / puzzle.rows,
          28.0,
        ].reduce((a, b) => a < b ? a : b);
        return Center(
          child: SizedBox(
            width: cell * puzzle.cols,
            height: cell * puzzle.rows,
            child: CustomPaint(
              painter: _HiddenBoardPainter(
                puzzle: puzzle,
                cell: Theme.of(context).colorScheme.surfaceContainerLowest,
                line: context.color.outlineVariant,
                frame: context.gameColors.cardBorder,
                pinned: context.color.onSurface,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HiddenBoardPainter extends CustomPainter {
  _HiddenBoardPainter({
    required this.puzzle,
    required this.cell,
    required this.line,
    required this.frame,
    required this.pinned,
  });

  final NonogramPuzzle puzzle;
  final Color cell;
  final Color line;
  final Color frame;
  final Color pinned;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width / puzzle.cols;
    final h = size.height / puzzle.rows;
    canvas.drawRect(Offset.zero & size, Paint()..color = cell);
    final pin = Paint()..color = pinned;
    for (final p in puzzle.pinnedCells) {
      canvas.drawRect(Rect.fromLTWH(p.col * w, p.row * h, w, h), pin);
    }
    if (w >= 4) {
      final paint = Paint()
        ..color = line
        ..strokeWidth = 1;
      for (var c = 1; c < puzzle.cols; c++) {
        canvas.drawLine(Offset(c * w, 0), Offset(c * w, size.height), paint);
      }
      for (var r = 1; r < puzzle.rows; r++) {
        canvas.drawLine(Offset(0, r * h), Offset(size.width, r * h), paint);
      }
    }
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..color = frame
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_HiddenBoardPainter old) =>
      old.puzzle != puzzle || old.cell != cell || old.line != line;
}
