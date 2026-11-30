import 'package:flutter/material.dart';
import 'package:nonogram/core/context_ext.dart';

// Building blocks shared by the sections of the tester tools screen.

void testerToast(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
}

Future<bool?> testerConfirm(
  BuildContext context, {
  required String title,
  required String message,
}) {
  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Huỷ'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Xoá'),
        ),
      ],
    ),
  );
}

class TesterSection extends StatelessWidget {
  const TesterSection({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                style: context.titleMedium.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

class TesterInfo extends StatelessWidget {
  const TesterInfo(this.label, this.value, {super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: context.bodyMedium.copyWith(
                color: context.color.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: context.bodyMedium.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class TesterNote extends StatelessWidget {
  const TesterNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(
        text,
        style: context.bodySmall.copyWith(
          color: context.color.onSurfaceVariant,
        ),
      ),
    );
  }
}

class TesterBtn {
  const TesterBtn(
    this.label,
    this.onPressed, {
    this.primary = false,
    this.danger = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool primary;
  final bool danger;
}

class TesterButtons extends StatelessWidget {
  const TesterButtons(this.buttons, {super.key});

  final List<TesterBtn> buttons;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final b in buttons)
            b.primary
                ? FilledButton(onPressed: b.onPressed, child: Text(b.label))
                : OutlinedButton(
                    onPressed: b.onPressed,
                    style: b.danger
                        ? OutlinedButton.styleFrom(
                            foregroundColor: context.color.error,
                          )
                        : null,
                    child: Text(b.label),
                  ),
        ],
      ),
    );
  }
}
