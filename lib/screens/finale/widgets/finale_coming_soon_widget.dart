import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/context_ext.dart';

/// Tells the player that more puzzles come with future app updates.
class FinaleComingSoonWidget extends StatelessWidget {
  const FinaleComingSoonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(LucideIcons.penTool, color: colors.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.nonogramFinaleComingSoonTitle,
                  style: context.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.nonogramFinaleComingSoonDesc,
                  style: context.bodyMedium.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
