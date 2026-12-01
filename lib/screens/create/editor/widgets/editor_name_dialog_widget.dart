import 'package:flutter/material.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';
import 'package:nonogram/widgets/dialogs/app_dialog.dart';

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
    return AppDialog(
      title: Text(l10n.createNameTitle, style: context.titleLarge),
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
          _NameField(
            fieldKey: const ValueKey('editor-name-title'),
            controller: _title,
            label: l10n.createNameLevel,
            required: true,
            hint: l10n.createNameLevelHint,
            note: empty ? l10n.createNameMissing : l10n.createNameRequired,
            noteIsError: empty,
            maxChars: CustomLevelRules.maxTitleChars,
            autofocus: widget.title.isEmpty,
            onChanged: () => setState(() {}),
            onSubmitted: _save,
          ),
          const SizedBox(height: 12),
          _NameField(
            fieldKey: const ValueKey('editor-name-author'),
            controller: _author,
            label: l10n.createNameAuthor,
            hint: l10n.createNameAuthorHint,
            note: l10n.createNameAuthorNote,
            maxChars: CustomLevelRules.maxAuthorChars,
            onChanged: () => setState(() {}),
            onSubmitted: _save,
          ),
        ],
      ),
      actions: [
        Expanded(
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(minimumSize: const Size(0, 52)),
            child: Text(l10n.commonCancel),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: FilledButton(
            key: const ValueKey('editor-name-save'),
            onPressed: _canSave ? _save : null,
            child: Text(l10n.commonSave),
          ),
        ),
      ],
    );
  }
}

/// A label above a rounded text field, with a note and a character counter
/// under it.
class _NameField extends StatelessWidget {
  const _NameField({
    required this.fieldKey,
    required this.controller,
    required this.label,
    required this.hint,
    required this.note,
    required this.maxChars,
    required this.onChanged,
    required this.onSubmitted,
    this.required = false,
    this.noteIsError = false,
    this.autofocus = false,
  });

  final Key fieldKey;
  final TextEditingController controller;
  final String label;
  final String hint;
  final String note;
  final int maxChars;
  final VoidCallback onChanged;
  final VoidCallback onSubmitted;
  final bool required;
  final bool noteIsError;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final scheme = context.color;
    OutlineInputBorder border(Color color, double width) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color, width: width),
    );
    final muted = context.bodySmall.copyWith(color: scheme.onSurfaceVariant);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            children: [
              if (required)
                TextSpan(
                  text: ' *',
                  style: TextStyle(color: scheme.error),
                ),
            ],
          ),
          style: context.labelLarge.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        TextField(
          key: fieldKey,
          controller: controller,
          autofocus: autofocus,
          maxLength: maxChars,
          textInputAction: TextInputAction.next,
          onChanged: (_) => onChanged(),
          onSubmitted: (_) => onSubmitted(),
          style: context.bodyLarge,
          decoration: InputDecoration(
            hintText: hint,
            counterText: '',
            isDense: true,
            filled: true,
            fillColor: scheme.surfaceContainerLowest,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            enabledBorder: border(scheme.outline, 1.5),
            focusedBorder: border(scheme.primary, 2),
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                note,
                style: noteIsError
                    ? muted.copyWith(
                        color: scheme.error,
                        fontWeight: FontWeight.w700,
                      )
                    : muted,
              ),
            ),
            Text(
              '${controller.text.characters.length}/$maxChars',
              style: muted.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ],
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
