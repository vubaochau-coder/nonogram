import 'package:nonogram/engine/custom_level/codec/custom_level_codec.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';
import 'package:nonogram/models/custom_level_entry.dart';

/// Outcome of receiving a scanned level code.
sealed class CustomLevelReceiveResult {
  const CustomLevelReceiveResult();
}

/// A new level, now in "Nhận được".
final class CustomLevelReceived extends CustomLevelReceiveResult {
  const CustomLevelReceived(this.entry);

  final CustomLevelEntry entry;
}

/// The same level was received before; [entry] is the saved one (with its
/// play record).
final class CustomLevelAlreadyReceived extends CustomLevelReceiveResult {
  const CustomLevelAlreadyReceived(this.entry);

  final CustomLevelEntry entry;
}

/// The code of one of the player's own levels.
final class CustomLevelIsOwn extends CustomLevelReceiveResult {
  const CustomLevelIsOwn(this.entry);

  final CustomLevelEntry entry;
}

/// The code cannot be read (another QR code, newer format, damaged).
final class CustomLevelUnreadable extends CustomLevelReceiveResult {
  const CustomLevelUnreadable(this.error);

  final CustomLevelFormatError error;
}

/// The code reads fine but the level breaks the rules (written by another
/// app, or by a newer app with looser rules).
final class CustomLevelInvalid extends CustomLevelReceiveResult {
  const CustomLevelInvalid(this.issues);

  final List<CustomLevelIssue> issues;
}
