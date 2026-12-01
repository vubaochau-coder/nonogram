import 'package:flutter/material.dart';
import 'package:nonogram/core/context_ext.dart';

/// Asks before deleting the custom level named [title].
Future<bool> confirmDelete(BuildContext context, String title) async {
  final l10n = context.l10n;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.createDeleteTitle(title)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.commonCancel),
        ),
        TextButton(
          key: const ValueKey('confirm-delete'),
          onPressed: () => Navigator.of(context).pop(true),
          style: TextButton.styleFrom(foregroundColor: context.color.error),
          child: Text(l10n.createDeleteAction),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
