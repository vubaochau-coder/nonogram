import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';

/// "Sáng tạo" card on the home screen and the Me tab: opens the Create
/// screen, where levels are drawn and QR codes scanned.
class CreateEntryCardWidget extends StatelessWidget {
  const CreateEntryCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.color;
    return Material(
      color: scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: context.gameColors.cardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: const ValueKey('create-entry'),
        onTap: () => context.navigate(const CreateHubIntent()),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const _GridIcon(),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.createTitle, style: context.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      l10n.createSubtitle,
                      style: context.bodyMedium.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(LucideIcons.chevronRight, color: scheme.outline),
            ],
          ),
        ),
      ),
    );
  }
}

/// 3 × 3 pixel picture standing for a drawn level.
class _GridIcon extends StatelessWidget {
  const _GridIcon();

  static const _pattern = [1, 1, 0, 0, 1, 1, 1, 0, 1];

  @override
  Widget build(BuildContext context) {
    final primary = context.color.primary;
    return Container(
      width: 48,
      height: 48,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: GridView.count(
        crossAxisCount: 3,
        mainAxisSpacing: 3,
        crossAxisSpacing: 3,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (final on in _pattern)
            DecoratedBox(
              decoration: BoxDecoration(
                color: on == 1 ? primary : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
        ],
      ),
    );
  }
}
