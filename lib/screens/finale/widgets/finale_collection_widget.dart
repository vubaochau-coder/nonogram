import 'package:flutter/material.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/data/nonogram_repository.dart';
import 'package:nonogram/widgets/nonogram_pixel_art.dart';

/// A wall of the most recently solved pictures, as a small mosaic.
class FinaleCollectionWidget extends StatelessWidget {
  const FinaleCollectionWidget({
    super.key,
    required this.solved,
    required this.total,
    required this.onTap,
  });

  static const columns = 6;

  final List<NonogramSolvedPuzzle> solved;
  final int total;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.color;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: colors.outlineVariant, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              GridView.count(
                crossAxisCount: columns,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [for (final item in solved) _Tile(item: item)],
              ),
              const SizedBox(height: 10),
              Text(
                context.l10n.nonogramFinaleCollectionCaption(total),
                style: context.bodySmall.copyWith(
                  color: colors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.item});

  final NonogramSolvedPuzzle item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: context.color.surfaceContainerLow,
        borderRadius: BorderRadius.circular(6),
      ),
      child: NonogramPixelArt.picture(context, item.puzzle.solution),
    );
  }
}
