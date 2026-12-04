import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/core/app_theme.dart';
import 'package:nonogram/core/onboarding_preferences.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:nonogram/data/custom_levels/custom_level_store.dart';
import 'package:nonogram/l10n/app_localizations.dart';
import 'package:nonogram/screens/coach/coach_spotlight_painter.dart';
import 'package:nonogram/screens/coach/coach_tour_overlay.dart';
import 'package:nonogram/screens/create/editor/level_editor_screen.dart';
import 'package:provider/provider.dart';
import 'package:toastification/toastification.dart';

/// The level editor's guide: a coach tour over the tools that opens by
/// itself once, and again from the "?" button.
void main() {
  Future<void> pump(WidgetTester tester, {OnboardingPreferences? prefs}) async {
    tester.view.physicalSize = const Size(412, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<CustomLevelRepository>.value(
            value: CustomLevelRepository(CustomLevelStore.inMemory()),
          ),
          if (prefs != null)
            Provider<OnboardingPreferences>.value(value: prefs),
        ],
        child: ToastificationWrapper(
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
            home: const LevelEditorScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final overlay = find.byType(CoachTourOverlay);
  final next = find.byKey(const ValueKey('coach-next'));

  testWidgets('opens by itself the first time and walks every tool', (
    tester,
  ) async {
    final prefs = OnboardingPreferences.inMemory();
    await pump(tester, prefs: prefs);

    expect(overlay, findsOneWidget);
    // Marked right away, so leaving halfway does not bring it back.
    expect(prefs.editorGuideSeen, isTrue);

    const titles = [
      'Bút',
      'Di chuyển',
      'Xoá hết, hoàn tác',
      'Tên màn',
      'Kiểm tra',
      'Lưu và chia sẻ',
    ];
    for (var i = 0; i < titles.length; i++) {
      final card = find.byKey(const ValueKey('coach-card'));
      expect(
        find.descendant(of: card, matching: find.text(titles[i])),
        findsOneWidget,
      );
      expect(find.text('${i + 1}/${titles.length}'), findsOneWidget);
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    expect(overlay, findsNothing);
  });

  testWidgets('every step lights up its widget, below or above the card', (
    tester,
  ) async {
    await pump(tester, prefs: OnboardingPreferences.inMemory());

    for (var i = 0; i < 6; i++) {
      final card = tester.getRect(find.byKey(const ValueKey('coach-card')));
      // The card never covers the lit area: it sits fully above or below.
      final painter = tester
          .widgetList<CustomPaint>(
            find.descendant(of: overlay, matching: find.byType(CustomPaint)),
          )
          .map((w) => w.painter)
          .whereType<CoachSpotlightPainter>()
          .first;
      final hole = painter.hole;
      expect(hole, isNotNull, reason: 'step ${i + 1} has a target');
      expect(card.overlaps(hole!), isFalse, reason: 'step ${i + 1}');
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
  });

  testWidgets('stays closed once seen; the "?" button shows it again', (
    tester,
  ) async {
    await pump(
      tester,
      prefs: OnboardingPreferences.inMemory(editorGuideSeen: true),
    );
    expect(overlay, findsNothing);

    await tester.tap(find.byKey(const ValueKey('editor-guide')));
    await tester.pumpAndSettle();
    expect(overlay, findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('coach-skip')));
    await tester.pumpAndSettle();
    expect(overlay, findsNothing);
  });

  testWidgets('does not open by itself without stored preferences', (
    tester,
  ) async {
    await pump(tester);
    expect(overlay, findsNothing);
  });
}
