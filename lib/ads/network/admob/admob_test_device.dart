import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// This device's hashed ID, as the Google Mobile Ads and UMP SDKs log it for
/// "add this device as a test device" (see `MainActivity.kt`).
///
/// It depends on the app signing key: the Firebase `dev` build and the Google
/// Play build of the same phone get different IDs. Null when unavailable.
abstract final class AdMobTestDevice {
  static const _channel = MethodChannel('com.chauvb.nonogram/ads_debug');
  static String? _cached;

  static Future<String?> hashedId() async {
    if (_cached != null) return _cached;
    try {
      return _cached = await _channel.invokeMethod<String>(
        'testDeviceHashedId',
      );
    } on Exception catch (e) {
      debugPrint('Test device ID: $e');
      return null;
    }
  }
}
