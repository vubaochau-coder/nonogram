import 'package:flutter/material.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';

/// Names chosen in the name dialog.
typedef LevelNames = ({String title, String author});

/// Asks for the level name (required) and the creator name (optional).
/// Returns null when cancelled.
Future<LevelNames?> showEditorNameDialog(
  BuildContext context, {
  String title = '',
  String author = '',
}) {
  return showDialog<LevelNames>(
    context: context,
    builder: (_) => EditorNameDialogWidget(title: title, author: author),
  );
}

class EditorNameDialogWidget extends StatefulWidget {
  const EditorNameDialogWidget({
    super.key,
    required this.title,
    required this.author,
  });

  final String title;
  final String author;

  @override
  State<EditorNameDialogWidget> createState() => _EditorNameDialogState();
}

class _EditorNameDialogState extends State<EditorNameDialogWidget> {
  late final _title = TextEditingController(text: widget.title);
  late final _author = TextEditingController(text: widget.author);

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    super.dispose();
  }

  bool get _canSave =>
      _title.text.trim().isNotEmpty &&
      CustomLevelRules.structureIssues(
        // Only the name rules matter here; any valid board will do.
        _probe(_title.text.trim(), _author.text.trim()),
      ).isEmpty;

  void _save() {
    if (!_canSave) return;
    Navigator.of(
      context,
    ).pop((title: _title.text.trim(), author: _author.text.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final empty = _title.text.trim().isEmpty;
    return AlertDialog(
      title: Text(l10n.createNameTitle),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.createNameDescription,
            style: context.bodyMedium.copyWith(
              color: context.color.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          _field(
            key: const ValueKey('editor-name-title'),
            controller: _title,
            label: '${l10n.createNameLevel} *',
            hint: l10n.createNameLevelHint,
            helper: empty ? l10n.createNameMissing : l10n.createNameRequired,
            maxChars: CustomLevelRules.maxTitleChars,
            autofocus: widget.title.isEmpty,
          ),
          const SizedBox(height: 12),
          _field(
            key: const ValueKey('editor-name-author'),
            controller: _author,
            label: l10n.createNameAuthor,
            hint: l10n.createNameAuthorHint,
            helper: l10n.createNameAuthorNote,
            maxChars: CustomLevelRules.maxAuthorChars,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          key: const ValueKey('editor-name-save'),
          onPressed: _canSave ? _save : null,
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }

  Widget _field({
    required Key key,
    required TextEditingController controller,
    required String label,
    required String hint,
    required String helper,
    required int maxChars,
    bool autofocus = false,
  }) {
    return TextField(
      key: key,
      controller: controller,
      autofocus: autofocus,
      maxLength: maxChars,
      textInputAction: TextInputAction.next,
      onChanged: (_) => setState(() {}),
      onSubmitted: (_) => _save(),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        helperText: helper,
        border: const OutlineInputBorder(),
      ),
    );
  }
}

/// A minimal valid board, to run only the name rules.
final _board = List.generate(
  CustomLevelRules.minSize,
  (_) => List.filled(CustomLevelRules.minSize, 1),
);

CustomLevel _probe(String title, String author) =>
    CustomLevel(title: title, author: author, solution: _board);
