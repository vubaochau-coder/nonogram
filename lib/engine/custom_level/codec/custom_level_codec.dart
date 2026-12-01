import 'dart:convert';

import '../custom_level.dart';
import 'base32.dart';
import 'bit_buffer.dart';
import 'crc32.dart';

/// Why a scanned code could not be read.
enum CustomLevelFormatError {
  /// Not a Pixel Nonogram level code at all (another QR code).
  notALevelCode,

  /// A level code from a newer app version: the app needs an update.
  unsupportedVersion,

  /// A level code that is damaged or was not written by the app.
  corrupted,
}

final class CustomLevelFormatException implements Exception {
  const CustomLevelFormatException(this.error, [this.detail = '']);

  final CustomLevelFormatError error;
  final String detail;

  @override
  String toString() => 'CustomLevelFormatException(${error.name}) $detail';
}

/// Turns a [CustomLevel] into the text stored in its QR code, and back.
///
/// Code: `NONO1-` + Base32 of the payload followed by its CRC-32. Payload,
/// as a bit stream (most significant bit first):
///
/// | Field | Bits |
/// |---|---|
/// | flags (reserved, 0) | 8 |
/// | rows, cols | 8 + 8 |
/// | solution, row by row, 1 = filled | rows × cols |
/// | pin count, then each pin as `row * cols + col` | 8 + n × w |
/// | title: byte length, then UTF-8 bytes | 8 + 8 × len |
/// | author: byte length, then UTF-8 bytes | 8 + 8 × len |
///
/// `w` is the bit length of `rows * cols - 1`. The last byte is padded with
/// zero bits. The decoder checks the format only; the level rules are
/// checked separately (`CustomLevelRules`).
abstract final class CustomLevelCodec {
  static const version = 1;
  static const prefix = 'NONO$version-';

  /// Length of the longest code a level within `CustomLevelRules` can get:
  /// 50 × 50, 20 pins, longest title and author. It fits QR version 25 at
  /// error correction level H (alphanumeric mode).
  static const maxCodeLength = 763;

  static String encode(CustomLevel level) {
    if (level.rows > 255 || level.cols > 255 || level.pinned.length > 255) {
      throw ArgumentError.value(level, 'level', 'Too large to encode');
    }
    final writer = BitWriter()
      ..write(0, 8)
      ..write(level.rows, 8)
      ..write(level.cols, 8);
    for (final row in level.solution) {
      for (final value in row) {
        writer.write(value, 1);
      }
    }
    final width = _pinWidth(level.rows, level.cols);
    final pins = [for (final p in level.pinned) p.row * level.cols + p.col]
      ..sort();
    writer.write(pins.length, 8);
    for (final index in pins) {
      writer.write(index, width);
    }
    _writeText(writer, level.title);
    _writeText(writer, level.author);
    final payload = writer.bytes;
    final crc = Crc32.of(payload);
    final bytes = [
      ...payload,
      for (var s = 24; s >= 0; s -= 8) crc >> s & 0xff,
    ];
    return prefix + Base32.encode(bytes);
  }

  /// Reads a scanned code. Throws [CustomLevelFormatException].
  static CustomLevel decode(String code) {
    final text = code.trim();
    final match = RegExp(r'^NONO(\d+)-').firstMatch(text.toUpperCase());
    if (match == null) {
      throw const CustomLevelFormatException(
        CustomLevelFormatError.notALevelCode,
      );
    }
    if (int.parse(match.group(1)!) != version) {
      throw const CustomLevelFormatException(
        CustomLevelFormatError.unsupportedVersion,
      );
    }
    try {
      return _decodePayload(_checkedPayload(text.substring(match.end)));
    } on FormatException catch (e) {
      throw CustomLevelFormatException(
        CustomLevelFormatError.corrupted,
        e.message,
      );
    }
  }

  static List<int> _checkedPayload(String base32) {
    final bytes = Base32.decode(base32);
    if (bytes.length < 5) throw const FormatException('Too short');
    final payload = bytes.sublist(0, bytes.length - 4);
    var crc = 0;
    for (final byte in bytes.sublist(bytes.length - 4)) {
      crc = (crc << 8) | byte;
    }
    if (crc != Crc32.of(payload)) {
      throw const FormatException('Checksum mismatch');
    }
    return payload;
  }

  static CustomLevel _decodePayload(List<int> payload) {
    final reader = BitReader(payload);
    if (reader.read(8) != 0) throw const FormatException('Unknown flags');
    final rows = reader.read(8);
    final cols = reader.read(8);
    if (rows == 0 || cols == 0) throw const FormatException('Empty board');
    final solution = [
      for (var r = 0; r < rows; r++)
        [for (var c = 0; c < cols; c++) reader.read(1)],
    ];
    final width = _pinWidth(rows, cols);
    final pinned = <CellPosition>{};
    for (var count = reader.read(8); count > 0; count--) {
      final index = reader.read(width);
      if (index >= rows * cols) throw const FormatException('Pin outside');
      pinned.add((row: index ~/ cols, col: index % cols));
    }
    final title = _readText(reader);
    final author = _readText(reader);
    if (!reader.atEnd) throw const FormatException('Trailing data');
    return CustomLevel(
      title: title,
      author: author,
      solution: solution,
      pinned: pinned,
    );
  }

  static int _pinWidth(int rows, int cols) {
    final cells = rows * cols;
    return cells <= 1 ? 1 : (cells - 1).bitLength;
  }

  static void _writeText(BitWriter writer, String text) {
    final bytes = utf8.encode(text);
    if (bytes.length > 255) {
      throw ArgumentError.value(text, 'text', 'Over 255 UTF-8 bytes');
    }
    writer
      ..write(bytes.length, 8)
      ..writeBytes(bytes);
  }

  static String _readText(BitReader reader) =>
      utf8.decode(reader.readBytes(reader.read(8)));
}
