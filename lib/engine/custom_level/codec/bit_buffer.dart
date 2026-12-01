/// Writes values bit by bit, most significant bit first.
final class BitWriter {
  final List<int> _bytes = [];
  int _bitCount = 0;

  /// Appends the lowest [width] bits of [value].
  void write(int value, int width) {
    for (var i = width - 1; i >= 0; i--) {
      if (_bitCount % 8 == 0) _bytes.add(0);
      if ((value >> i) & 1 == 1) {
        _bytes[_bytes.length - 1] |= 0x80 >> (_bitCount % 8);
      }
      _bitCount++;
    }
  }

  void writeBytes(List<int> bytes) {
    for (final byte in bytes) {
      write(byte, 8);
    }
  }

  /// The bytes written so far; the last one is padded with zero bits.
  List<int> get bytes => List.unmodifiable(_bytes);
}

/// Reads what a [BitWriter] wrote. Throws [FormatException] past the end.
final class BitReader {
  BitReader(this._bytes);

  final List<int> _bytes;
  int _position = 0;

  int read(int width) {
    var value = 0;
    for (var i = 0; i < width; i++) {
      final byteIndex = _position >> 3;
      if (byteIndex >= _bytes.length) {
        throw const FormatException('Unexpected end of data');
      }
      final bit = (_bytes[byteIndex] >> (7 - (_position & 7))) & 1;
      value = (value << 1) | bit;
      _position++;
    }
    return value;
  }

  List<int> readBytes(int count) => [for (var i = 0; i < count; i++) read(8)];

  /// Whether only zero padding bits of the last byte are left.
  bool get atEnd {
    if (_position >= _bytes.length * 8) return true;
    // A whole unread byte is data, never padding.
    if (_position & 7 == 0) return false;
    if (_bytes.length - (_position >> 3) > 1) return false;
    final rest = 8 - (_position & 7);
    return _bytes.last & ((1 << rest) - 1) == 0;
  }
}
