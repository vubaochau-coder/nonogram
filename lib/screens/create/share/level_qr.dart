import 'package:qr_flutter/qr_flutter.dart';

/// QR code of a level code, at error correction level H so the app logo
/// can cover its center.
///
/// The code only uses QR alphanumeric characters (`CustomLevelCodec`),
/// which pack 5.5 bits per character instead of 8, so it is added in that
/// mode: the largest level then fits version 25 instead of version 31.
QrCode levelQrCode(String code) {
  for (var version = 1; version <= 40; version++) {
    final qr = QrCode(version, QrErrorCorrectLevel.H)..addAlphaNumeric(code);
    try {
      // Building the image is what checks the data fits this version.
      QrImage(qr);
      return qr;
    } on InputTooLongException {
      continue;
    }
  }
  throw ArgumentError.value(code.length, 'code', 'Too long for a QR code');
}
