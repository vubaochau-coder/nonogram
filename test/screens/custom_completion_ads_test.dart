import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/ads/ad_service.dart';
import 'package:nonogram/screens/play/completion_navigation.dart';
import 'package:provider/provider.dart';

import '../mocks/fake_ad_service.dart';

void main() {
  late FakeAdService ads;

  setUp(() => ads = FakeAdService());

  /// Home, then the Create screen, then the completion screen of a custom
  /// level with its two buttons.
  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      Provider<AdService>.value(
        value: ads,
        child: MaterialApp(
          home: const Text('home'),
          routes: {
            '/create': (_) => const Text('create'),
            '/done': (context) => Column(
              children: [
                TextButton(
                  onPressed: () => leaveCustomCompletion(context),
                  child: const Text('back to create'),
                ),
                TextButton(
                  onPressed: () => leaveCustomCompletion(context, toHome: true),
                  child: const Text('home button'),
                ),
              ],
            ),
          },
        ),
      ),
    );
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pushNamed('/create');
    await tester.pumpAndSettle();
    navigator.pushNamed('/done');
    await tester.pumpAndSettle();
  }

  testWidgets('leaving to Create gives the interstitial its chance', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('back to create'));
    await tester.pumpAndSettle();
    expect(ads.levelExits, 1);
    expect(find.text('create'), findsOneWidget);
  });

  testWidgets('leaving to the home screen does too', (tester) async {
    await pump(tester);
    await tester.tap(find.text('home button'));
    await tester.pumpAndSettle();
    expect(ads.levelExits, 1);
    expect(find.text('home'), findsOneWidget);
  });
}
