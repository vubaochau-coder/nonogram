/// Base32 (RFC 4648 alphabet, no padding).
///
/// Its characters (A–Z, 2–7) all belong to the QR alphanumeric mode, which
/// packs 5.5 bits per character, so a Base32 code costs almost nothing over
/// raw bytes in a QR code and scanners always return it as plain text.
abstract final class Base32 {
  static const alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567';

  static String encode(List<int> bytes) {
    final out = StringBuffer();
    var buffer = 0;
    var bits = 0;
    for (final byte in bytes) {
      buffer = (buffer << 8) | (byte & 0xff);
      bits += 8;
      while (bits >= 5) {
        bits -= 5;
        out.write(alphabet[(buffer >> bits) & 31]);
      }
      buffer &= (1 << bits) - 1;
    }
    if (bits > 0) out.write(alphabet[(buffer << (5 - bits)) & 31]);
    return out.toString();
  }

  /// Decodes [text] (case-insensitive). Throws [FormatException] on a
  /// character outside the alphabet or non-zero padding bits.
  static List<int> decode(String text) {
    final out = <int>[];
    var buffer = 0;
    var bits = 0;
    for (final char in text.toUpperCase().split('')) {
      final value = alphabet.indexOf(char);
      if (value < 0) throw FormatException('Not a Base32 character: $char');
      buffer = (buffer << 5) | value;
      bits += 5;
      if (bits >= 8) {
        bits -= 8;
        out.add((buffer >> bits) & 0xff);
      }
      buffer &= (1 << bits) - 1;
    }
    if (buffer != 0) throw const FormatException('Non-zero padding bits');
    return out;
  }
}
