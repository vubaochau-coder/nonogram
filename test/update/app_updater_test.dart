import 'package:nonogram/update/app_updater.dart';
import 'package:nonogram/update/update_gateway.dart';
import 'package:nonogram/update/update_status.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeGateway implements UpdateGateway {
  _FakeGateway(this.status, {this.downloads = true, this.fails = false});

  final UpdateStatus status;
  final bool downloads;
  final bool fails;
  int downloadCalls = 0;
  int installCalls = 0;

  @override
  Future<UpdateStatus> check() async {
    if (fails) throw Exception('not installed from Play');
    return status;
  }

  @override
  Future<bool> download() async {
    downloadCalls++;
    return downloads;
  }

  @override
  Future<void> install() async => installCalls++;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  void lifecycle(AppLifecycleState state) =>
      TestWidgetsFlutterBinding.instance.handleAppLifecycleStateChanged(state);

  test('no update: nothing is downloaded or installed', () async {
    final gateway = _FakeGateway(UpdateStatus.none);
    await AppUpdater(gateway).start();
    expect(gateway.downloadCalls, 0);
    expect(gateway.installCalls, 0);
  });

  test('a check that fails is ignored', () async {
    final gateway = _FakeGateway(UpdateStatus.available, fails: true);
    await AppUpdater(gateway).start();
    expect(gateway.downloadCalls, 0);
  });

  test('an update downloaded earlier installs at launch', () async {
    final gateway = _FakeGateway(UpdateStatus.downloaded);
    await AppUpdater(gateway).start();
    expect(gateway.installCalls, 1);
  });

  test('declined card: nothing waits to install', () async {
    final gateway = _FakeGateway(UpdateStatus.available, downloads: false);
    final updater = AppUpdater(gateway);
    await updater.start();
    expect(gateway.downloadCalls, 1);
    expect(updater.waitingForBackground, isFalse);
  });

  test('downloaded update installs once the app is in background', () async {
    final gateway = _FakeGateway(UpdateStatus.available);
    final updater = AppUpdater(gateway);
    await updater.start();
    expect(updater.waitingForBackground, isTrue);
    expect(gateway.installCalls, 0);

    lifecycle(AppLifecycleState.inactive);
    expect(gateway.installCalls, 0);
    lifecycle(AppLifecycleState.hidden);
    lifecycle(AppLifecycleState.paused);
    await Future<void>.delayed(Duration.zero);
    expect(gateway.installCalls, 1);
    expect(updater.waitingForBackground, isFalse);

    lifecycle(AppLifecycleState.resumed);
    lifecycle(AppLifecycleState.inactive);
    lifecycle(AppLifecycleState.hidden);
    lifecycle(AppLifecycleState.paused);
    await Future<void>.delayed(Duration.zero);
    expect(gateway.installCalls, 1);
  });
}
