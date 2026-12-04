import 'dart:math';

import 'package:flutter/material.dart';
import 'package:nonogram/core/context_ext.dart';

import 'coach_card_layout_delegate.dart';

/// The card of a coach step: below the lit area when there is room,
/// otherwise above (see [CoachCardLayoutDelegate]); in the middle of the
/// screen when nothing is lit.
class CoachCardWidget extends StatelessWidget {
  const CoachCardWidget({
    super.key,
    required this.screen,
    required this.safe,
    required this.target,
    required this.icon,
    required this.title,
    required this.body,
    required this.stepLabel,
    required this.isLast,
    required this.onNext,
    required this.onSkip,
  });

  final Size screen;
  final EdgeInsets safe;
  final Rect? target;
  final IconData icon;
  final String title;
  final String body;
  final String stepLabel;
  final bool isLast;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  static const double _gap = 12;
  static const double _margin = 16;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.color;
    final width = min(360.0, screen.width - safe.horizontal - _margin * 2);

    final card = Material(
      key: const ValueKey('coach-card'),
      color: colors.surface,
      elevation: 8,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 16, 10, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      icon,
                      size: 18,
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: context.titleMedium.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    stepLabel,
                    style: context.labelMedium.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(body, style: context.bodyMedium),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                if (!isLast)
                  TextButton(
                    key: const ValueKey('coach-skip'),
                    onPressed: onSkip,
                    style: TextButton.styleFrom(
                      foregroundColor: colors.onSurfaceVariant,
                    ),
                    child: Text(l10n.nonogramCoachSkip),
                  ),
                const Spacer(),
                TextButton(
                  key: const ValueKey('coach-next'),
                  onPressed: onNext,
                  child: Text(
                    isLast ? l10n.nonogramCoachDone : l10n.nonogramCoachNext,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    return Positioned.fill(
      child: CustomSingleChildLayout(
        delegate: CoachCardLayoutDelegate(
          target: target,
          safe: safe,
          width: width,
          margin: _margin,
          gap: _gap,
        ),
        child: card,
      ),
    );
  }
}
