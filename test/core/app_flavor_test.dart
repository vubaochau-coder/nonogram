import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/core/app_flavor.dart';

void main() {
  test('tester tools are compiled into debug and test builds', () {
    // Release builds compile them in only with --dart-define=FLAVOR=dev.
    expect(kTesterToolsCompiled, isTrue);
  });

  test('only the dev flavor has tester tools', () {
    expect(AppFlavor.fromName('dev').hasTesterTools, isTrue);
    expect(AppFlavor.fromName('store').hasTesterTools, isFalse);
    expect(AppFlavor.fromName(null).hasTesterTools, isFalse);
  });
}
