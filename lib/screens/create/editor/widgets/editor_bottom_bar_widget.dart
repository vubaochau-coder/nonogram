import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/context_ext.dart';

import '../editor_guide.dart';
import '../level_editor_controller.dart';

/// Bottom of the level editor: the drawing tools above "Save draft" /
/// "Share". While the level is checked, the buttons are disabled and the
/// tools give way to a progress line.
class EditorBottomBarWidget extends StatelessWidget {
  const EditorBottomBarWidget({
    super.key,
    required this.controller,
    required this.checking,
    required this.guide,
    required this.onSaveDraft,
    required this.onShare,
  });

  final LevelEditorController controller;
  final bool checking;

  /// Keys the editor guide points at.
  final EditorGuide guide;
  final VoidCallback onSaveDraft;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 64,
          child: checking
              ? const _CheckingStatus()
              : _Tools(controller: controller, guide: guide),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: context.color.surfaceContainerLowest,
            border: Border(
              top: BorderSide(color: context.gameColors.cardBorder),
            ),
          ),
          child: SafeArea(top: false, child: _actions(context)),
        ),
      ],
    );
  }

  Widget _actions(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      child: Row(
        children: [
          Expanded(
            key: guide.saveDraft,
            child: OutlinedButton(
              key: const ValueKey('editor-save-draft'),
              onPressed: checking ? null : onSaveDraft,
              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 50)),
              child: Text(l10n.createSaveDraft),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            key: guide.share,
            child: FilledButton.icon(
              key: const ValueKey('editor-share'),
              onPressed: checking ? null : onShare,
              style: FilledButton.styleFrom(minimumSize: const Size(0, 50)),
              icon: const Icon(LucideIcons.share2, size: 18),
              // The label stays put while checking: the progress line
              // above says what is going on, and a longer label gets cut.
              label: Text(
                l10n.createShareAction,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tools extends StatelessWidget {
  const _Tools({required this.controller, required this.guide});

  final LevelEditorController controller;
  final EditorGuide guide;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        Widget tool(EditorTool tool, IconData icon, String label) {
          final selected = controller.tool == tool;
          return KeyedSubtree(
            key: switch (tool) {
              EditorTool.pen => guide.pen,
              EditorTool.move => guide.move,
            },
            child: IconButton(
              key: ValueKey('editor-tool-${tool.name}'),
              tooltip: label,
              isSelected: selected,
              onPressed: () => controller.tool = tool,
              style: IconButton.styleFrom(
                minimumSize: const Size(56, 46),
                backgroundColor: selected ? context.color.primary : null,
                foregroundColor: selected ? context.color.onPrimary : null,
              ),
              icon: Icon(icon),
            ),
          );
        }

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            tool(EditorTool.pen, LucideIcons.pencil, l10n.createToolPen),
            tool(EditorTool.move, LucideIcons.hand, l10n.createToolMove),
            IconButton(
              key: guide.clear,
              tooltip: l10n.createClearAll,
              onPressed: controller.isEmpty ? null : controller.clearAll,
              icon: const Icon(LucideIcons.eraser),
            ),
            SizedBox(
              height: 28,
              child: VerticalDivider(color: context.color.outlineVariant),
            ),
            IconButton(
              key: guide.undo,
              tooltip: l10n.createUndo,
              onPressed: controller.canUndo ? controller.undo : null,
              icon: const Icon(LucideIcons.undo2),
            ),
            IconButton(
              key: guide.redo,
              tooltip: l10n.createRedo,
              onPressed: controller.canRedo ? controller.redo : null,
              icon: const Icon(LucideIcons.redo2),
            ),
          ],
        );
      },
    );
  }
}

class _CheckingStatus extends StatelessWidget {
  const _CheckingStatus();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.createCheckingDetail,
            style: context.labelLarge,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          const ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(3)),
            child: LinearProgressIndicator(minHeight: 6),
          ),
        ],
      ),
    );
  }
}
