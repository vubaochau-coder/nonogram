import 'package:flutter/widgets.dart';

/// One step of a coach tour: a card with [icon], [title] and [body], next
/// to the part of the screen [target] returns (global coordinates). A null
/// target, or one that returns null, puts the card in the middle of the
/// screen with no highlighted area.
class CoachTourStep {
  const CoachTourStep({
    required this.icon,
    required this.title,
    required this.body,
    this.target,
  });

  final IconData icon;
  final String title;
  final String body;

  /// Looked up on every build, so the highlight follows rotations and
  /// layout changes.
  final Rect? Function()? target;

  /// The global rectangle of the widget under [key], or null when it is
  /// not laid out.
  static Rect? rectOf(GlobalKey key) {
    final box = key.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize || !box.attached) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  /// The smallest rectangle around every laid-out widget in [keys].
  static Rect? rectAround(List<GlobalKey> keys) {
    Rect? all;
    for (final key in keys) {
      final rect = rectOf(key);
      if (rect == null) continue;
      all = all == null ? rect : all.expandToInclude(rect);
    }
    return all;
  }
}
