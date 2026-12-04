import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/core/app_locale.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/data/custom_levels/custom_level_receive_result.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:nonogram/data/custom_levels/custom_level_store.dart';
import 'package:nonogram/data/nonogram_repository.dart';
import 'package:nonogram/engine/custom_level/codec/custom_level_codec.dart';
import 'package:nonogram/l10n/app_localizations.dart';
import 'package:nonogram/screens/create/create_hub_screen.dart';
import 'package:nonogram/screens/create/editor/level_editor_screen.dart';
import 'package:nonogram/screens/create/editor/widgets/editor_guess_sheet_widget.dart';
import 'package:nonogram/screens/create/editor/widgets/editor_name_dialog_widget.dart';
import 'package:nonogram/screens/create/receive/received_level_screen.dart';
import 'package:nonogram/screens/create/share/share_level_screen.dart';
import 'package:nonogram/screens/create/widgets/confirm_delete_dialog_widget.dart';
import 'package:provider/provider.dart';

import '../engine/custom_level/custom_level_fixtures.dart';
import '../mocks/fake_nonogram_repository.dart';

/// The Create screens in every language on a small phone, with the real
/// Nunito font, to catch long translations that overflow.
void main() {
  setUpAll(() async {
    final loader = FontLoader('Nunito');
    for (final weight in ['Regular', 'SemiBold', 'Bold', 'ExtraBold']) {
      final bytes = File('assets/fonts/Nunito-$weight.ttf').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  });

  late CustomLevelRepository repository;
  late String ownId;
  late String receivedId;

  setUp(() async {
    repository = CustomLevelRepository(CustomLevelStore.inMemory());
    await repository.saveDraft(level(catRows, title: 'Draft cat'));
    ownId = (await repository.saveChecked(
      level(catRows, title: 'A rather long level name', author: 'Alexandra'),
    )).id;
    final code = CustomLevelCodec.encode(
      level(catRows, title: 'From a friend', author: 'Maximilian'),
    );
    receivedId =
        ((await repository.receive(code)) as CustomLevelReceived).entry.id;
  });

  Future<void> pump(WidgetTester tester, Locale locale, Widget home) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<CustomLevelRepository>.value(value: repository),
          Provider<NonogramRepository>.value(value: FakeNonogramRepository()),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          locale: locale,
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

  for (final language in appLanguages) {
    final locale = language.locale;
    group(language.tag, () {
      testWidgets('hub, both tabs', (tester) async {
        await pump(tester, locale, const CreateHubScreen());
        expect(tester.takeException(), isNull);
        await tester.tap(find.byType(Tab).first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('editor, name dialog and guess sheet', (tester) async {
        await pump(tester, locale, LevelEditorScreen(entryId: ownId));
        expect(tester.takeException(), isNull);
        final context = tester.element(find.byType(LevelEditorScreen));
        showEditorNameDialog(context, title: 'Cat', author: 'An');
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        Navigator.of(context).pop();
        await tester.pumpAndSettle();
        showEditorGuessSheet(context, sharing: true, pinCount: 2, maxPins: 4);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        Navigator.of(context).pop();
        await tester.pumpAndSettle();
        showEditorGuessSheet(context, sharing: false, pinCount: 2, maxPins: 4);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('editor guide, every step', (tester) async {
        await pump(tester, locale, LevelEditorScreen(entryId: ownId));
        await tester.tap(find.byKey(const ValueKey('editor-guide')));
        await tester.pumpAndSettle();
        for (var step = 0; step < 6; step++) {
          expect(tester.takeException(), isNull, reason: 'step ${step + 1}');
          await tester.tap(find.byKey(const ValueKey('coach-next')));
          await tester.pumpAndSettle();
        }
        expect(find.byKey(const ValueKey('coach-card')), findsNothing);
      });

      testWidgets('delete and leave dialogs', (tester) async {
        await pump(tester, locale, const CreateHubScreen());
        final context = tester.element(find.byType(CreateHubScreen));
        final l10n = AppLocalizations.of(context)!;
        confirmDelete(context, 'A rather long level name');
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        Navigator.of(context).pop();
        await tester.pumpAndSettle();
        confirmDestructive(
          context,
          title: l10n.createLeaveTitle,
          message: l10n.createLeaveBody,
          confirmLabel: l10n.createLeaveAction,
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets('share and received screens', (tester) async {
        await pump(
          tester,
          locale,
          ShareLevelScreen(entryId: ownId, justSaved: true),
        );
        expect(tester.takeException(), isNull);
        await pump(
          tester,
          locale,
          ReceivedLevelScreen(entryId: receivedId, alreadyHad: true),
        );
        expect(tester.takeException(), isNull);
      });
    });
  }
}
