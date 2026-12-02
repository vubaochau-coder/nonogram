import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/core/app_navigator.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/data/custom_levels/custom_level_receive_result.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:nonogram/data/custom_levels/custom_level_store.dart';
import 'package:nonogram/data/nonogram_repository.dart';
import 'package:nonogram/engine/custom_level/codec/custom_level_codec.dart';
import 'package:nonogram/l10n/app_localizations.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:nonogram/screens/create/create_hub_screen.dart';
import 'package:nonogram/screens/create/editor/level_editor_screen.dart';
import 'package:nonogram/screens/create/receive/receive_level_handler.dart';
import 'package:nonogram/screens/create/receive/received_level_screen.dart';
import 'package:nonogram/screens/create/share/share_level_screen.dart';
import 'package:provider/provider.dart';
import 'package:toastification/toastification.dart';

import '../../engine/custom_level/custom_level_fixtures.dart';
import '../../mocks/fake_nonogram_repository.dart';

void main() {
  late CustomLevelRepository repository;

  setUp(() {
    repository = CustomLevelRepository(CustomLevelStore.inMemory());
  });

  Future<void> pump(WidgetTester tester, Widget home) async {
    tester.view.physicalSize = const Size(412, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<CustomLevelRepository>.value(value: repository),
          Provider<NonogramRepository>.value(value: FakeNonogramRepository()),
        ],
        child: ToastificationWrapper(
          child: MaterialApp(
            navigatorKey: AppNavigator.navigatorKey,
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
      ),
    );
    await tester.pump();
  }

  Future<CustomLevelEntry> receiveCat() async {
    final code = CustomLevelCodec.encode(
      level(catRows, title: 'Mèo của An', author: 'An'),
    );
    return ((await repository.receive(code)) as CustomLevelReceived).entry;
  }

  testWidgets('hub lists own and received levels', (tester) async {
    await repository.saveDraft(level(catRows, title: 'Nháp mèo'));
    await repository.saveChecked(level(catRows, title: 'Mèo xong'));
    final received = await receiveCat();
    await pump(tester, const CreateHubScreen());

    // Something new arrived: the hub opens on "Nhận được".
    expect(find.text('Mèo của An'), findsOneWidget);
    expect(find.text('Mới'), findsOneWidget);
    // Size, difficulty and the sender, as on Pixel Akari's tiles.
    expect(find.textContaining(RegExp(r'Độ khó \d+/10 · An$')), findsOneWidget);

    await tester.tap(find.text('Của tôi (2)'));
    await tester.pumpAndSettle();
    expect(find.text('Nháp mèo'), findsOneWidget);
    expect(find.text('Nháp'), findsOneWidget);
    expect(find.text('Đã kiểm tra'), findsOneWidget);
    // Only the checked level can be shared.
    expect(find.byTooltip('Chia sẻ'), findsOneWidget);
    expect(received.status, CustomLevelStatus.unplayed);
  });

  testWidgets('an empty hub says what to do and that there are no rewards', (
    tester,
  ) async {
    await pump(tester, const CreateHubScreen());
    expect(find.text('Của tôi (0)'), findsOneWidget);
    expect(find.text('Nhận được (0)'), findsOneWidget);
    expect(
      find.text('Chưa có màn nào. Bấm Tạo màn mới để vẽ.'),
      findsOneWidget,
    );
    expect(find.textContaining('không nhận thưởng'), findsOneWidget);
    expect(find.byKey(const ValueKey('create-new-level')), findsOneWidget);
    expect(find.byKey(const ValueKey('create-scan')), findsOneWidget);
  });

  testWidgets('editor saves a drawing as a named draft', (tester) async {
    await pump(tester, const LevelEditorScreen());
    final canvas = find.byKey(const ValueKey('editor-canvas'));
    final center = tester.getCenter(canvas);
    for (var i = 0; i < 5; i++) {
      await tester.tapAt(center + Offset(i * 26.0, 0));
    }
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('editor-save-draft')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('editor-name-title')),
      'Thanh ngang',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('editor-name-save')));
    await tester.pumpAndSettle();

    final saved = repository.mine.single;
    expect(saved.level.title, 'Thanh ngang');
    expect(saved.status, CustomLevelStatus.draft);
    expect(saved.level.solution, [
      [1, 1, 1, 1, 1],
    ]);
    // Let the toast time out.
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('sharing a too small picture is refused', (tester) async {
    await pump(tester, const LevelEditorScreen());
    await tester.tapAt(
      tester.getCenter(find.byKey(const ValueKey('editor-canvas'))),
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('editor-share')));
    await tester.pump(const Duration(milliseconds: 500));
    // No check starts and nothing is saved.
    expect(find.text('Đang kiểm tra màn chơi'), findsNothing);
    expect(repository.mine, isEmpty);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('share screen shows the QR card of a checked level', (
    tester,
  ) async {
    final entry = await repository.saveChecked(
      level(catRows, title: 'Mèo nhà mình', author: 'Bảo'),
    );
    await pump(tester, ShareLevelScreen(entryId: entry.id, justSaved: true));
    await tester.pumpAndSettle();
    expect(find.text('Mèo nhà mình'), findsOneWidget);
    expect(find.textContaining('tạo bởi Bảo'), findsOneWidget);
    expect(find.text('Lưu ảnh QR'), findsOneWidget);
    expect(find.text('Đã kiểm tra và lưu vào Màn của tôi'), findsOneWidget);
  });

  testWidgets('received screen hides the picture and names the sender', (
    tester,
  ) async {
    final entry = await receiveCat();
    await pump(
      tester,
      ReceivedLevelScreen(entryId: entry.id, alreadyHad: true),
    );
    expect(find.text('An gửi bạn một màn'), findsOneWidget);
    expect(find.text('Bạn đã có màn này rồi.'), findsOneWidget);
    expect(find.text('Chơi ngay'), findsOneWidget);
  });
  testWidgets('the share button keeps its label while checking', (
    tester,
  ) async {
    await pump(tester, const LevelEditorScreen());
    final center = tester.getCenter(
      find.byKey(const ValueKey('editor-canvas')),
    );
    for (var r = 0; r < 5; r++) {
      for (var c = 0; c < 5; c++) {
        await tester.tapAt(center + Offset(c * 26.0, r * 26.0));
      }
    }
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('editor-share')));
    await tester.pump(const Duration(milliseconds: 100));
    final share = find.byKey(const ValueKey('editor-share'));
    expect(tester.widget<ButtonStyleButton>(share).onPressed, isNull);
    expect(
      find.descendant(of: share, matching: find.text('Chia sẻ')),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('a scanned code says whether its preview opened', (tester) async {
    await pump(tester, const SizedBox());
    // The navigator outlives the routes the handler replaces.
    final context = AppNavigator.navigatorKey.currentContext!;
    final code = CustomLevelCodec.encode(
      level(catRows, title: 'Mèo của An', author: 'An'),
    );

    // A new level and one already received both open the preview, so the
    // scan screen stops reading codes.
    expect(await receiveLevelCode(context, repository, code), isTrue);
    await tester.pumpAndSettle();
    expect(await receiveLevelCode(context, repository, code), isTrue);
    await tester.pumpAndSettle();
    expect(find.byType(ReceivedLevelScreen), findsOneWidget);

    // Anything else keeps the scan screen reading.
    expect(await receiveLevelCode(context, repository, 'hello'), isFalse);
    await tester.pump(const Duration(seconds: 5));
  });
}
