import 'dart:math';

import 'package:flutter/widgets.dart';

/// Đặt thẻ dưới vùng sáng nếu vừa, không thì phía trên; màn ngang thấp
/// thường không vừa cả hai, khi đó đặt bên trái / phải vùng sáng (bên rộng
/// hơn). Không chỗ nào vừa (vùng sáng chiếm gần hết màn) hoặc không có vùng
/// sáng thì đặt giữa màn hình.
class CoachCardLayoutDelegate extends SingleChildLayoutDelegate {
  CoachCardLayoutDelegate({
    required this.target,
    required this.safe,
    required this.width,
    required this.margin,
    required this.gap,
  });

  final Rect? target;
  final EdgeInsets safe;
  final double width;
  final double margin;
  final double gap;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    return BoxConstraints(
      minWidth: width,
      maxWidth: width,
      maxHeight: max(0, constraints.maxHeight - safe.vertical - margin * 2),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final t = target;
    final minX = safe.left + margin;
    final maxX = max(minX, size.width - safe.right - margin - childSize.width);
    final minY = safe.top + margin;
    final maxY = max(
      minY,
      size.height - safe.bottom - margin - childSize.height,
    );
    final centerY = (minY + maxY) / 2;
    if (t == null) {
      return Offset(
        ((size.width - childSize.width) / 2).clamp(minX, maxX),
        centerY,
      );
    }
    final x = (t.center.dx - childSize.width / 2).clamp(minX, maxX);
    final belowY = t.bottom + gap;
    final aboveY = t.top - gap - childSize.height;
    final fitsBelow =
        belowY + childSize.height <= size.height - safe.bottom - margin;
    final fitsAbove = aboveY >= minY;
    final below = size.height - t.bottom;
    final above = t.top;
    if (fitsBelow && (below >= above || !fitsAbove)) return Offset(x, belowY);
    if (fitsAbove) return Offset(x, aboveY);

    final y = (t.center.dy - childSize.height / 2).clamp(minY, maxY);
    final rightX = t.right + gap;
    final leftX = t.left - gap - childSize.width;
    final fitsRight =
        rightX + childSize.width <= size.width - safe.right - margin;
    final fitsLeft = leftX >= minX;
    final right = size.width - t.right;
    final left = t.left;
    if (fitsRight && (right >= left || !fitsLeft)) return Offset(rightX, y);
    if (fitsLeft) return Offset(leftX, y);
    return Offset(x, centerY);
  }

  @override
  bool shouldRelayout(CoachCardLayoutDelegate old) =>
      old.target != target ||
      old.safe != safe ||
      old.width != width ||
      old.margin != margin ||
      old.gap != gap;
}
