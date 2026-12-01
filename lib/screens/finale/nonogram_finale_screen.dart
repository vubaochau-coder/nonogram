import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/core/duration_format.dart';
import 'package:nonogram/data/nonogram_repository.dart';

import 'widgets/finale_badge_widget.dart';
import 'widgets/finale_collection_widget.dart';
import 'widgets/finale_coming_soon_widget.dart';

typedef _FinaleData = ({NonogramCompletionSummary summary, int total});

/// Shown when the player asks for the next level after solving every level:
/// congratulates them and says new levels come with future app updates.
class NonogramFinaleScreen extends StatefulWidget {
  const NonogramFinaleScreen({super.key});

  /// Pictures in the mosaic: three full rows.
  static const mosaicSize = FinaleCollectionWidget.columns * 3;

  @override
  State<NonogramFinaleScreen> createState() => _NonogramFinaleScreenState();
}

class _NonogramFinaleScreenState extends State<NonogramFinaleScreen> {
  late final Future<_FinaleData> _data;

  @override
  void initState() {
    super.initState();
    _data = _load(context.read<NonogramRepository>());
  }

  static Future<_FinaleData> _load(NonogramRepository repository) async {
    final summary = await repository.getCompletionSummary(
      recentLimit: NonogramFinaleScreen.mosaicSize,
    );
    return (summary: summary, total: await repository.getTotalLevels());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: FutureBuilder<_FinaleData>(
          future: _data,
          builder: (context, snapshot) {
            final data = snapshot.data;
            if (data == null) {
              return const Center(child: CircularProgressIndicator());
            }
            return _FinaleBody(data: data);
          },
        ),
      ),
    );
  }
}

class _FinaleBody extends StatelessWidget {
  const _FinaleBody({required this.data});

  final _FinaleData data;

  void _openCollection(BuildContext context) =>
      context.navigate(const NonogramCompletedResultsIntent());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final summary = data.summary;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: Column(
                  children: [
                    const FinaleBadgeWidget(),
                    Text(
                      l10n.nonogramFinaleTitle(data.total),
                      style: context.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.nonogramFinaleSubtitle,
                      style: context.bodyMedium.copyWith(
                        color: context.color.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    if (summary.recent.isNotEmpty) ...[
                      FinaleCollectionWidget(
                        solved: summary.recent,
                        total: data.total,
                        onTap: () => _openCollection(context),
                      ),
                      const SizedBox(height: 14),
                    ],
                    _Stats(summary: summary),
                    const SizedBox(height: 14),
                    const FinaleComingSoonWidget(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: _Actions(onCollection: () => _openCollection(context)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats({required this.summary});

  final NonogramCompletionSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final best = summary.bestMs;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [
        _StatChip(
          icon: LucideIcons.clock,
          color: context.gameColors.success,
          label: l10n.nonogramFinaleTotalTime(
            context.formatPlayTime(summary.totalPlayMs),
          ),
        ),
        if (best != null)
          _StatChip(
            icon: LucideIcons.zap,
            color: context.color.primary,
            label: l10n.nonogramFinaleBestTime(context.formatPlayTime(best)),
          ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.icon,
    required this.color,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: context.color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: context.color.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Flexible(child: Text(label, style: context.labelLarge)),
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.onCollection});

  final VoidCallback onCollection;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.of(context).maybePop(),
            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
            child: Text(l10n.nonogramPlayActionDashboard),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: FilledButton.icon(
            onPressed: onCollection,
            style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
            icon: const Icon(LucideIcons.layoutGrid),
            label: Text(l10n.nonogramFinaleViewCollection),
          ),
        ),
      ],
    );
  }
}
