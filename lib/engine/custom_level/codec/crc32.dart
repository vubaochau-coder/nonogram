/// CRC-32 (IEEE 802.3, as in zip and PNG).
abstract final class Crc32 {
  static final List<int> _table = List.generate(256, (n) {
    var c = n;
    for (var k = 0; k < 8; k++) {
      c = (c & 1) != 0 ? 0xedb88320 ^ (c >> 1) : c >> 1;
    }
    return c;
  });

  static int of(List<int> bytes) {
    var crc = 0xffffffff;
    for (final byte in bytes) {
      crc = _table[(crc ^ byte) & 0xff] ^ (crc >> 8);
    }
    return crc ^ 0xffffffff;
  }
}
