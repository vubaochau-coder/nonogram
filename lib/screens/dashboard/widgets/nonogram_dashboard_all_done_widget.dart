import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';

import '../dashboard_navigation.dart';

/// Hero content once every level is solved: says new levels come with the
/// next update; "Continue" opens the finale screen.
class NonogramDashboardAllDoneWidget extends StatelessWidget {
  const NonogramDashboardAllDoneWidget({super.key, required this.total});

  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.16),
                shape: BoxShape.circle,
              ),
              child: Icon(
                LucideIcons.trophy,
                color: context.gameColors.reward,
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.nonogramDashboardAllDoneTitle,
                    style: context.titleLarge.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.nonogramDashboardAllDoneDesc(total),
                    style: context.bodyMedium.copyWith(
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: context.gameColors.heroStart,
            ),
            onPressed: () =>
                openFromDashboard(context, const NonogramFinaleIntent()),
            icon: const Icon(LucideIcons.play),
            label: Text(l10n.nonogramDashboardResumeAction),
          ),
        ),
      ],
    );
  }
}
