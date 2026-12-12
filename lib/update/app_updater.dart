import 'dart:async';

import 'package:flutter/widgets.dart';

import 'update_gateway.dart';
import 'update_status.dart';

/// Offers a newer store version once per launch. The download runs while
/// the player keeps playing; the install (which restarts the app) waits
/// until the app goes to the background, so it never cuts a level short.
/// An update downloaded earlier and never installed installs at launch.
final class AppUpdater with WidgetsBindingObserver {
  AppUpdater(this._gateway);

  final UpdateGateway _gateway;
  bool _waiting = false;

  /// True while a downloaded update waits for the app to go to the
  /// background.
  bool get waitingForBackground => _waiting;

  /// Checks the store. Never throws: builds not installed from the store
  /// (debug, testers, emulators) just skip the update.
  Future<void> start() async {
    try {
      switch (await _gateway.check()) {
        case UpdateStatus.none:
          return;
        case UpdateStatus.downloaded:
          await _gateway.install();
        case UpdateStatus.available:
          if (await _gateway.download()) _waitForBackground();
      }
    } catch (e) {
      debugPrint('App update: $e');
    }
  }

  void _waitForBackground() {
    _waiting = true;
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_waiting || state != AppLifecycleState.paused) return;
    _waiting = false;
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_install());
  }

  Future<void> _install() async {
    try {
      await _gateway.install();
    } catch (e) {
      debugPrint('App update install: $e');
    }
  }
}
