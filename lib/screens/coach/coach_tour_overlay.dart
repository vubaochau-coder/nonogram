import 'package:flutter/material.dart';
import 'package:nonogram/core/context_ext.dart';

import 'coach_card_widget.dart';
import 'coach_spotlight_painter.dart';
import 'coach_tour_step.dart';

/// The coach tour itself: a dark layer with a lit hole around the current
/// step's target and the step's card next to it. Tapping anywhere goes to
/// the next step; everything underneath is blocked.
class CoachTourOverlay extends StatefulWidget {
  const CoachTourOverlay({
    super.key,
    required this.steps,
    required this.onFinished,
  });

  final List<CoachTourStep> steps;
  final VoidCallback onFinished;

  @override
  State<CoachTourOverlay> createState() => _CoachTourOverlayState();
}

class _CoachTourOverlayState extends State<CoachTourOverlay> {
  int _index = 0;

  bool get _isLast => _index == widget.steps.length - 1;

  void _next() {
    if (_isLast) {
      widget.onFinished();
    } else {
      setState(() => _index++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = widget.steps[_index];
    // A new screen size (rotation) rebuilds, so the target is looked up
    // again.
    final screen = MediaQuery.sizeOf(context);
    final padding = MediaQuery.paddingOf(context);
    final target = step.target?.call()?.inflate(6);
    final scrim = Colors.black.withValues(alpha: 0.62);
    final ring = context.color.primary;

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              key: const ValueKey('coach-barrier'),
              behavior: HitTestBehavior.opaque,
              onTap: _next,
              // TweenAnimationBuilder takes no null end (release builds
              // paint ErrorWidget's grey box over the screen): a step
              // without a target paints the dark layer directly.
              child: target == null
                  ? CustomPaint(
                      size: screen,
                      painter: CoachSpotlightPainter(
                        hole: null,
                        scrim: scrim,
                        ring: ring,
                      ),
                    )
                  : TweenAnimationBuilder<Rect?>(
                      tween: RectTween(end: target),
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      builder: (context, rect, _) => CustomPaint(
                        size: screen,
                        painter: CoachSpotlightPainter(
                          hole: rect,
                          scrim: scrim,
                          ring: ring,
                        ),
                      ),
                    ),
            ),
          ),
          CoachCardWidget(
            key: ValueKey(_index),
            screen: screen,
            safe: padding,
            target: target,
            icon: step.icon,
            title: step.title,
            body: step.body,
            stepLabel: context.l10n.nonogramCoachStep(
              _index + 1,
              widget.steps.length,
            ),
            isLast: _isLast,
            onNext: _next,
            onSkip: widget.onFinished,
          ),
        ],
      ),
    );
  }
}
