import 'package:flutter/material.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/widgets/dialogs/app_dialog.dart';

/// Asks before deleting the custom level named [title].
Future<bool> confirmDelete(BuildContext context, String title) {
  final l10n = context.l10n;
  return confirmDestructive(
    context,
    title: l10n.createDeleteTitle(title),
    message: l10n.createDeleteBody,
    confirmLabel: l10n.createDeleteAction,
    confirmKey: const ValueKey('confirm-delete'),
  );
}

/// App-styled yes / no dialog whose "yes" loses something (a level, unsaved
/// changes). True when confirmed.
Future<bool> confirmDestructive(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  Key? confirmKey,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) {
      final scheme = context.color;
      return AppDialog(
        title: Text(title, style: context.titleLarge),
        content: Text(
          message,
          style: context.bodyMedium.copyWith(color: scheme.onSurfaceVariant),
        ),
        actions: [
          Expanded(
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              style: TextButton.styleFrom(minimumSize: const Size(0, 52)),
              child: Text(context.l10n.commonCancel),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: FilledButton(
              key: confirmKey,
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: scheme.error,
                foregroundColor: scheme.onError,
              ),
              child: Text(confirmLabel),
            ),
          ),
        ],
      );
    },
  );
  return confirmed ?? false;
}
