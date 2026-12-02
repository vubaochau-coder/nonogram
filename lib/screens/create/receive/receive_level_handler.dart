import 'package:flutter/material.dart';
import 'package:nonogram/core/app_route_intent.dart';
import 'package:nonogram/core/context_ext.dart';
import 'package:nonogram/core/toast_utils.dart';
import 'package:nonogram/data/custom_levels/custom_level_receive_result.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:nonogram/engine/custom_level/codec/custom_level_codec.dart';

/// Saves a scanned [code] and opens its preview, or tells the player why
/// it cannot be played. The scan screen stays open on failure.
///
/// Returns whether the preview opened: the scan screen is then on its way
/// out and must stop reading codes.
Future<bool> receiveLevelCode(
  BuildContext context,
  CustomLevelRepository repository,
  String code,
) async {
  final l10n = context.l10n;
  final navigator = Navigator.of(context);
  final result = await repository.receive(code);
  bool open(String id, {bool alreadyHad = false}) {
    navigator.pushReplacement(
      ReceivedLevelIntent(entryId: id, alreadyHad: alreadyHad).route(),
    );
    return true;
  }

  switch (result) {
    case CustomLevelReceived(:final entry):
      return open(entry.id);
    case CustomLevelAlreadyReceived(:final entry):
      return open(entry.id, alreadyHad: true);
    case CustomLevelIsOwn():
      ToastUtils.info(title: l10n.createScanOwn);
    case CustomLevelInvalid():
      ToastUtils.warning(title: l10n.createScanInvalid);
    case CustomLevelUnreadable(:final error):
      ToastUtils.warning(
        title: switch (error) {
          CustomLevelFormatError.notALevelCode => l10n.createScanNotLevel,
          CustomLevelFormatError.unsupportedVersion => l10n.createScanUpdate,
          CustomLevelFormatError.corrupted => l10n.createScanBroken,
        },
      );
  }
  return false;
}
