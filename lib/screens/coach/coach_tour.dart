import 'dart:async';

import 'package:flutter/material.dart';

import 'coach_tour_overlay.dart';
import 'coach_tour_step.dart';

/// Covers the screen with a coach tour, one step of [steps] at a time.
/// Completes when the player has seen every step or skipped the rest.
Future<void> showCoachTour(
  BuildContext context, {
  required List<CoachTourStep> steps,
}) {
  if (steps.isEmpty) return Future.value();
  final overlay = Overlay.of(context, rootOverlay: true);
  late final OverlayEntry entry;
  var finished = false;
  final done = Completer<void>();
  void finish() {
    if (finished) return;
    finished = true;
    entry.remove();
    done.complete();
  }

  entry = OverlayEntry(
    builder: (_) => CoachTourOverlay(steps: steps, onFinished: finish),
  );
  overlay.insert(entry);
  return done.future;
}
