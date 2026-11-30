import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/ads/ad_service.dart';
import 'package:nonogram/checkin/check_in_service.dart';
import 'package:nonogram/checkin/game_clock.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/data/nonogram_repository.dart';
import 'package:nonogram/l10n/app_localizations.dart';
import 'package:nonogram/premium/premium_controller.dart';
import 'package:nonogram/screens/me/me_screen.dart';
import 'package:nonogram/tester/tester_purchase_gateway.dart';
import 'package:nonogram/tester/tester_settings.dart';
import 'package:nonogram/tester/tester_tools_screen.dart';
import 'package:provider/provider.dart';

import '../mocks/fake_ad_service.dart';
import '../mocks/fake_nonogram_repository.dart';
import '../mocks/fake_purchase_gateway.dart';

void main() {
  late TesterSettings settings;
  late GameClock clock;
  late FakeNonogramRepository repository;
  late CheckInService checkIn;
  late PremiumController premium;

  setUp(() async {
    settings = TesterSettings.inMemory();
    clock = GameClock.inMemory(
      trusted: FakeTrustedClock(null),
      device: () => DateTime(2026, 11, 13, 9),
      debugShift: settings.dayShift,
    );
    repository = FakeNonogramRepository(today: () => clock.today);
    premium = PremiumController.inMemory(
      gateway: TesterPurchaseGateway(settings: settings),
    );
    checkIn = CheckInService.inMemory(
      clock: clock,
      isPremium: () => premium.isPremium,
    )..attach(repository);
  });

  tearDown(() {
    checkIn.dispose();
    premium.dispose();
  });

  Future<void> pump(
    WidgetTester tester,
    Widget home, {
    bool withTester = true,
    AdService? ads,
  }) async {
    tester.view.physicalSize = const Size(360, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await premium.initialize();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<NonogramRepository>.value(value: repository),
          ChangeNotifierProvider.value(value: clock),
          ChangeNotifierProvider.value(value: checkIn),
          ChangeNotifierProvider.value(value: premium),
          if (withTester) ChangeNotifierProvider.value(value: settings),
          if (ads != null) Provider<AdService>.value(value: ads),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          locale: const Locale('vi'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: home,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('me page links to the tools only in the dev build', (
    tester,
  ) async {
    await pump(tester, const MeScreen(), withTester: false);
    expect(find.byKey(const ValueKey('me-tester-tools')), findsNothing);

    await pump(tester, const MeScreen());
    await tester.tap(find.byKey(const ValueKey('me-tester-tools')));
    await tester.pumpAndSettle();
    expect(find.byType(TesterToolsScreen), findsOneWidget);
  });

  testWidgets('time travel, fast check-in and fake purchase', (tester) async {
    await pump(tester, const TesterToolsScreen());
    expect(find.text('13/11/2026'), findsOneWidget);

    await tester.tap(find.text('+1 ngày'));
    await tester.pumpAndSettle();
    expect(find.text('14/11/2026  (tua +1 ngày)'), findsOneWidget);

    await tester.tap(find.text('Điểm danh 7 ngày (tới quà mốc)'));
    await tester.pumpAndSettle();
    expect(checkIn.count, 7);
    expect(checkIn.claimedMilestones(2026, 11), {7});

    await tester.tap(find.text('Bấm mua'));
    await tester.pumpAndSettle();
    expect(premium.isPremium, isTrue);
    expect(find.text('ĐÃ MUA'), findsOneWidget);

    await tester.tap(find.text('Hoàn tiền / thu hồi'));
    await tester.pumpAndSettle();
    expect(premium.isPremium, isFalse);

    // Chờ thông báo dưới đáy màn hình tắt (nó che các nút ở đáy).
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('+10 gợi ý'),
      200,
      scrollable: _list,
    );
    await tester.ensureVisible(find.text('+10 gợi ý'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+10 gợi ý'));
    await tester.pumpAndSettle();
    expect((await repository.getPowerUps()).hints, greaterThanOrEqualTo(10));
  });

  testWidgets('jumps the campaign to any level', (tester) async {
    await pump(tester, const TesterToolsScreen());
    final field = find.widgetWithText(TextField, 'Hoàn thành tới màn (0–10)');
    await tester.scrollUntilVisible(field, 200, scrollable: _list);
    await tester.ensureVisible(find.text('Xoá tiến độ'));
    await tester.pumpAndSettle();
    expect(find.text('0/10 màn'), findsOneWidget);

    await tester.enterText(field, '4');
    await tester.tap(find.text('Hoàn thành tới màn này'));
    await tester.pumpAndSettle();
    expect(find.text('4/10 màn'), findsOneWidget);
    expect(await repository.getNextPlayableLevel(), 5);

    await tester.tap(find.text('Tới màn cuối'));
    await tester.pumpAndSettle();
    expect(await repository.getNextPlayableLevel(), 10);

    await tester.tap(find.text('Hoàn thành hết'));
    await tester.pumpAndSettle();
    expect(await repository.getNextPlayableLevel(), isNull);
  });

  testWidgets('simulated EEA resets consent and opens ad privacy', (
    tester,
  ) async {
    final ads = FakeAdService();
    await pump(tester, const TesterToolsScreen(), ads: ads);
    final eea = find.byKey(const ValueKey('tester-consent-eea'));
    await tester.scrollUntilVisible(eea, 200, scrollable: _list);
    await tester.ensureVisible(find.text('Xoá lựa chọn & hỏi lại'));
    await tester.pumpAndSettle();
    expect(find.text('ẩn (không cần)'), findsOneWidget);
    expect(find.text('Consent status: unknown'), findsOneWidget);
    final open = find.text('Mở "Quyền riêng tư quảng cáo"');
    expect(
      tester
          .widget<OutlinedButton>(
            find.ancestor(of: open, matching: find.byType(OutlinedButton)),
          )
          .onPressed,
      isNull,
    );

    await tester.tap(eea);
    await tester.pumpAndSettle();
    expect(settings.consentDebugEea, isTrue);
    expect(ads.consentResets, 1);

    ads.privacyRequired = true;
    await tester.pumpAndSettle();
    expect(find.text('đang hiện'), findsOneWidget);
    await tester.tap(open);
    await tester.pumpAndSettle();
    expect(ads.privacyShown, 1);
  });
}

/// The tools list (text fields add scrollables of their own).
final _list = find.byType(Scrollable).first;
