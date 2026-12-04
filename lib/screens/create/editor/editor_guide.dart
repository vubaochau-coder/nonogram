import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/l10n/app_localizations.dart';

import '../../coach/coach_tour.dart';
import '../../coach/coach_tour_step.dart';

/// The level editor's guide: a coach tour over the tools, the level name,
/// Check and the save buttons. It opens by itself the first time the
/// editor opens, and from the "?" button in the app bar.
///
/// The editor puts these keys on the widgets the tour points at.
class EditorGuide {
  final pen = GlobalKey(debugLabel: 'editor-guide-pen');
  final move = GlobalKey(debugLabel: 'editor-guide-move');
  final clear = GlobalKey(debugLabel: 'editor-guide-clear');
  final undo = GlobalKey(debugLabel: 'editor-guide-undo');
  final redo = GlobalKey(debugLabel: 'editor-guide-redo');
  final name = GlobalKey(debugLabel: 'editor-guide-name');
  final check = GlobalKey(debugLabel: 'editor-guide-check');
  final saveDraft = GlobalKey(debugLabel: 'editor-guide-save-draft');
  final share = GlobalKey(debugLabel: 'editor-guide-share');

  /// The tour, in screen order: tools first, then the top bar, then the
  /// save buttons.
  List<CoachTourStep> steps(AppLocalizations l10n) => [
    CoachTourStep(
      icon: LucideIcons.pencil,
      title: l10n.createGuidePenTitle,
      body: l10n.createGuidePenBody,
      target: () => CoachTourStep.rectOf(pen),
    ),
    CoachTourStep(
      icon: LucideIcons.hand,
      title: l10n.createGuideMoveTitle,
      body: l10n.createGuideMoveBody,
      target: () => CoachTourStep.rectOf(move),
    ),
    CoachTourStep(
      icon: LucideIcons.eraser,
      title: l10n.createGuideEditTitle,
      body: l10n.createGuideEditBody,
      target: () => CoachTourStep.rectAround([clear, undo, redo]),
    ),
    CoachTourStep(
      icon: LucideIcons.edit3,
      title: l10n.createGuideNameTitle,
      body: l10n.createGuideNameBody,
      target: () => CoachTourStep.rectOf(name),
    ),
    CoachTourStep(
      icon: LucideIcons.checkCircle2,
      title: l10n.createGuideCheckTitle,
      body: l10n.createGuideCheckBody,
      target: () => CoachTourStep.rectOf(check),
    ),
    CoachTourStep(
      icon: LucideIcons.share2,
      title: l10n.createGuideSaveTitle,
      body: l10n.createGuideSaveBody,
      target: () => CoachTourStep.rectAround([saveDraft, share]),
    ),
  ];

  /// Shows the tour over [context]'s screen.
  Future<void> show(BuildContext context) =>
      showCoachTour(context, steps: steps(context.l10n));
}
