import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Firebase Crashlytics on Android: native crashes, plus Dart errors that
/// Flutter catches without closing the app (Play Console never sees those).
/// Reports are sent from release builds only; debug builds keep printing
/// errors to the console as usual.
abstract final class CrashReporting {
  /// Call once, after `WidgetsFlutterBinding.ensureInitialized()`. Never
  /// throws: a Firebase failure only means no crash reports.
  static Future<void> start() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await Firebase.initializeApp();
      final crashlytics = FirebaseCrashlytics.instance;
      await crashlytics.setCrashlyticsCollectionEnabled(kReleaseMode);
      if (!kReleaseMode) return;
      FlutterError.onError = crashlytics.recordFlutterFatalError;
      PlatformDispatcher.instance.onError = (error, stack) {
        unawaited(crashlytics.recordError(error, stack, fatal: true));
        return true;
      };
    } on Object catch (error) {
      debugPrint('Crash reporting unavailable: $error');
    }
  }
}
