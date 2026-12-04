import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/onboarding_preferences.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/core/toast_utils.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:provider/provider.dart';

import 'editor_guide.dart';
import 'level_editor_check.dart';
import 'level_editor_controller.dart';
import 'widgets/editor_bottom_bar_widget.dart';
import 'widgets/editor_canvas_widget.dart';
import 'widgets/editor_guess_sheet_widget.dart';
import 'widgets/editor_name_dialog_widget.dart';
import '../widgets/confirm_delete_dialog_widget.dart';

part 'level_editor_flow.dart';

/// Draws a custom level on an unbounded canvas, then saves it as a draft
/// or checks and shares it (see `docs/custom_levels.md`).
class LevelEditorScreen extends StatefulWidget {
  const LevelEditorScreen({super.key, this.entryId});

  /// The own level to edit; null draws a new one.
  final String? entryId;

  @override
  State<LevelEditorScreen> createState() => _LevelEditorScreenState();
}

class _LevelEditorScreenState extends State<LevelEditorScreen>
    with SingleTickerProviderStateMixin, _EditorFlow {
  @override
  late final CustomLevelRepository repository = context
      .read<CustomLevelRepository>();
  @override
  late final LevelEditorController controller;
  @override
  late final AnimationController wave;

  bool _showHint = true;

  /// Keys the guide points at, and the guide itself.
  final _guide = EditorGuide();

  @override
  void initState() {
    super.initState();
    wave = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    );
    final entry = widget.entryId == null
        ? null
        : repository.byId(widget.entryId!);
    final level = entry?.level;
    entryId = entry?.id;
    title = level?.title ?? '';
    author = level?.author ?? repository.authorName;
    controller = LevelEditorController(
      filled: [
        for (var r = 0; r < (level?.rows ?? 0); r++)
          for (var c = 0; c < level!.cols; c++)
            if (level.solution[r][c] == 1) (row: r, col: c),
      ],
      pinned: level?.pinned ?? const {},
    )..addListener(_onDrawingChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeShowGuide());
  }

  /// Opens the guide by itself the first time the editor opens. Marked as
  /// seen right away, so leaving halfway does not bring it back.
  void _maybeShowGuide() {
    if (!mounted) return;
    final OnboardingPreferences prefs;
    try {
      prefs = context.read<OnboardingPreferences>();
    } on ProviderNotFoundException {
      return;
    }
    if (prefs.editorGuideSeen) return;
    prefs.markEditorGuideSeen();
    _guide.show(context);
  }

  bool _wasDirty = false;

  /// Any edit hides the "needs guessing" outline of the last check, and
  /// the back button starts asking once there are unsaved changes.
  void _onDrawingChanged() {
    final staleGuesses = guessCells.isNotEmpty && !checking;
    if (!staleGuesses && controller.isDirty == _wasDirty) return;
    setState(() {
      _wasDirty = controller.isDirty;
      if (staleGuesses) guessCells = const {};
    });
  }

  @override
  void dispose() {
    controller
      ..removeListener(_onDrawingChanged)
      ..dispose();
    wave.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !checking && !hasUnsavedChanges,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !checking) confirmLeave();
      },
      child: Scaffold(
        appBar: _appBar(context),
        body: Column(
          children: [
            Expanded(child: _canvas(context)),
            EditorBottomBarWidget(
              controller: controller,
              checking: checking,
              guide: _guide,
              onSaveDraft: saveDraft,
              onShare: share,
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _appBar(BuildContext context) {
    final l10n = context.l10n;
    return AppBar(
      title: InkWell(
        key: _guide.name,
        onTap: checking ? null : rename,
        child: Text(
          title.isEmpty ? l10n.createEditorNewTitle : title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      actions: [
        IconButton(
          key: const ValueKey('editor-guide'),
          tooltip: l10n.createGuideAction,
          onPressed: checking ? null : () => _guide.show(context),
          icon: const Icon(LucideIcons.helpCircle),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: KeyedSubtree(
            key: _guide.check,
            child: TextButton.icon(
              key: const ValueKey('editor-check'),
              onPressed: checking ? null : checkNow,
              icon: const Icon(LucideIcons.checkCircle2, size: 18),
              label: Text(l10n.createCheckAction),
            ),
          ),
        ),
      ],
    );
  }

  Widget _canvas(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.color.surfaceContainer,
        border: Border.symmetric(
          horizontal: BorderSide(color: context.gameColors.cardBorder),
        ),
      ),
      child: ClipRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            EditorCanvasWidget(
              controller: controller,
              enabled: !checking,
              guessCells: guessCells,
              wave: checking ? wave : null,
            ),
            Positioned(left: 12, top: 12, right: 72, child: _topChip(context)),
          ],
        ),
      ),
    );
  }

  Widget _topChip(BuildContext context) {
    final l10n = context.l10n;
    if (checking) return _Chip(text: l10n.createChecking);
    if (guessCells.isNotEmpty) {
      return _Chip(
        text: l10n.createGuessCount(guessCells.length),
        color: context.gameColors.reward,
      );
    }
    if (!_showHint) return const SizedBox.shrink();
    return _Chip(
      text: l10n.createShrinkHint,
      icon: LucideIcons.info,
      onClose: () => setState(() => _showHint = false),
    );
  }
}

/// Small floating note in the top-left corner of the canvas.
class _Chip extends StatelessWidget {
  const _Chip({required this.text, this.icon, this.color, this.onClose});

  final String text;
  final IconData? icon;
  final Color? color;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final accent = color ?? context.color.primary;
    return Align(
      alignment: Alignment.topLeft,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.color.surfaceContainerLowest.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: accent.withValues(alpha: 0.5)),
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(10, 8, onClose == null ? 12 : 4, 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon ?? LucideIcons.alertTriangle, size: 16, color: accent),
              const SizedBox(width: 8),
              Flexible(child: Text(text, style: context.bodySmall)),
              if (onClose != null)
                IconButton(
                  tooltip: context.l10n.createHideHint,
                  onPressed: onClose,
                  visualDensity: VisualDensity.compact,
                  iconSize: 16,
                  icon: const Icon(LucideIcons.x),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
