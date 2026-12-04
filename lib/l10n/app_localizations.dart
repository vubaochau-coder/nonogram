import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// App name
  ///
  /// In en, this message translates to:
  /// **'Pixel Nonogram'**
  String get appTitle;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @nonogramDashboardContinueLevel.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String nonogramDashboardContinueLevel(int level);

  /// No description provided for @nonogramDashboardProgressSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Progress'**
  String get nonogramDashboardProgressSectionTitle;

  /// No description provided for @nonogramDashboardStatCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get nonogramDashboardStatCompleted;

  /// No description provided for @nonogramGuideIntro.
  ///
  /// In en, this message translates to:
  /// **'Nonograms are logic puzzles with simple rules and challenging solutions. The goal is to reveal hidden pictures by filling cells based on numbers on the side of the grid.'**
  String get nonogramGuideIntro;

  /// No description provided for @nonogramGuideMethodDivisionDesc.
  ///
  /// In en, this message translates to:
  /// **'If joining two filled pieces would make a block bigger than the largest number, the square between them must be empty. Mark it with X to keep them apart.'**
  String get nonogramGuideMethodDivisionDesc;

  /// No description provided for @nonogramGuideMethodDivisionTitle.
  ///
  /// In en, this message translates to:
  /// **'5. Division'**
  String get nonogramGuideMethodDivisionTitle;

  /// No description provided for @nonogramGuideMethodDoublePositioningDesc.
  ///
  /// In en, this message translates to:
  /// **'Sometimes a filled square can belong to only one or two of the numbers. Try each possibility: squares that stay empty in every one of them get an X.'**
  String get nonogramGuideMethodDoublePositioningDesc;

  /// No description provided for @nonogramGuideMethodDoublePositioningTitle.
  ///
  /// In en, this message translates to:
  /// **'6. Double positioning'**
  String get nonogramGuideMethodDoublePositioningTitle;

  /// No description provided for @nonogramGuideMethodInaccessibilityDesc.
  ///
  /// In en, this message translates to:
  /// **'Squares that no block can reach are empty. Try each block at its furthest positions around the filled squares; anything outside that range gets an X.'**
  String get nonogramGuideMethodInaccessibilityDesc;

  /// No description provided for @nonogramGuideMethodInaccessibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'3. Inaccessibility'**
  String get nonogramGuideMethodInaccessibilityTitle;

  /// No description provided for @nonogramGuideMethodNotFitDesc.
  ///
  /// In en, this message translates to:
  /// **'A gap between X\'s (or between an X and the edge) that is shorter than every number that could go there can\'t hold a block: mark it with X.'**
  String get nonogramGuideMethodNotFitDesc;

  /// No description provided for @nonogramGuideMethodNotFitTitle.
  ///
  /// In en, this message translates to:
  /// **'4. Doesn\'t fit in'**
  String get nonogramGuideMethodNotFitTitle;

  /// No description provided for @nonogramGuideMethodSuperpositionMultiDesc.
  ///
  /// In en, this message translates to:
  /// **'With several numbers, push the whole group left (keeping one empty square between blocks), then right. Where the same block covers a square in both positions, that square is filled. Quick check: add up the numbers and the gaps; what\'s left over is how far each block can move.'**
  String get nonogramGuideMethodSuperpositionMultiDesc;

  /// No description provided for @nonogramGuideMethodSuperpositionMultiTitle.
  ///
  /// In en, this message translates to:
  /// **'Superposition (Multiple Clues)'**
  String get nonogramGuideMethodSuperpositionMultiTitle;

  /// No description provided for @nonogramGuideMethodSuperpositionSimpleDesc.
  ///
  /// In en, this message translates to:
  /// **'If a number is more than half its line, part of it is always filled. Imagine the block pushed all the way left, then all the way right: the squares it covers both times are filled for sure. Example: 7 in 10 squares always fills the middle 4.'**
  String get nonogramGuideMethodSuperpositionSimpleDesc;

  /// No description provided for @nonogramGuideMethodSuperpositionSimpleTitle.
  ///
  /// In en, this message translates to:
  /// **'Superposition (Single Clue)'**
  String get nonogramGuideMethodSuperpositionSimpleTitle;

  /// No description provided for @nonogramGuideMethodWallPushingDesc.
  ///
  /// In en, this message translates to:
  /// **'A filled square near the edge limits where its block can be. The block can\'t go past the edge, so it must extend away from it. Example: 5 with the 4th square filled: even pushed against the left edge, the block still covers the 5th square.'**
  String get nonogramGuideMethodWallPushingDesc;

  /// No description provided for @nonogramGuideMethodWallPushingTitle.
  ///
  /// In en, this message translates to:
  /// **'2. Pushing off from the walls'**
  String get nonogramGuideMethodWallPushingTitle;

  /// No description provided for @nonogramGuideRuleDesc.
  ///
  /// In en, this message translates to:
  /// **'Each number represents one continuous block of filled cells in that row or column. If there are multiple numbers, they represent separate blocks, and each block must be separated from the next by at least one empty cell. For example, 3 1 means a block of 3 filled cells, then at least 1 empty cell, then a block of 1 filled cell.'**
  String get nonogramGuideRuleDesc;

  /// No description provided for @nonogramGuideRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Core rule: what the numbers mean'**
  String get nonogramGuideRuleTitle;

  /// No description provided for @nonogramGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Nonogram solving techniques'**
  String get nonogramGuideTitle;

  /// No description provided for @nonogramHistoryCompletedOn.
  ///
  /// In en, this message translates to:
  /// **'Completed on {date}'**
  String nonogramHistoryCompletedOn(String date);

  /// No description provided for @nonogramHistoryDetailNotFound.
  ///
  /// In en, this message translates to:
  /// **'Level details not found.'**
  String get nonogramHistoryDetailNotFound;

  /// No description provided for @nonogramHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No completed levels yet.'**
  String get nonogramHistoryEmpty;

  /// No description provided for @nonogramHistoryLevel.
  ///
  /// In en, this message translates to:
  /// **'Level {n}'**
  String nonogramHistoryLevel(int n);

  /// No description provided for @nonogramHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get nonogramHistoryTitle;

  /// No description provided for @nonogramPlayActionNextLevelFixed.
  ///
  /// In en, this message translates to:
  /// **'Next Level'**
  String get nonogramPlayActionNextLevelFixed;

  /// No description provided for @nonogramPlayActionShowClues.
  ///
  /// In en, this message translates to:
  /// **'Show clues'**
  String get nonogramPlayActionShowClues;

  /// No description provided for @nonogramPlayCompletionMessage.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You have completed Level {level}.'**
  String nonogramPlayCompletionMessage(int level);

  /// No description provided for @nonogramPlayCompletionTitle.
  ///
  /// In en, this message translates to:
  /// **'Puzzle Solved!'**
  String get nonogramPlayCompletionTitle;

  /// No description provided for @nonogramPlayDurationFormat.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m {seconds}s'**
  String nonogramPlayDurationFormat(int minutes, int seconds);

  /// No description provided for @nonogramPlayHintLabel.
  ///
  /// In en, this message translates to:
  /// **'Hint ({count})'**
  String nonogramPlayHintLabel(int count);

  /// No description provided for @nonogramPlayNoNextLevelToast.
  ///
  /// In en, this message translates to:
  /// **'No next level available yet.'**
  String get nonogramPlayNoNextLevelToast;

  /// No description provided for @nonogramPlayPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Nonogram'**
  String get nonogramPlayPageTitle;

  /// No description provided for @nonogramSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get nonogramSettingsTitle;

  /// No description provided for @nonogramDashboardContinueNext.
  ///
  /// In en, this message translates to:
  /// **'Next challenge'**
  String get nonogramDashboardContinueNext;

  /// No description provided for @nonogramDashboardPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get nonogramDashboardPlay;

  /// No description provided for @nonogramDashboardResumeAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get nonogramDashboardResumeAction;

  /// No description provided for @nonogramDashboardInProgressBadge.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get nonogramDashboardInProgressBadge;

  /// No description provided for @nonogramDashboardDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty {value}'**
  String nonogramDashboardDifficulty(String value);

  /// No description provided for @nonogramDashboardSolvedOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} puzzles solved'**
  String nonogramDashboardSolvedOfTotal(int completed, int total);

  /// No description provided for @nonogramDashboardStatFastest.
  ///
  /// In en, this message translates to:
  /// **'Fastest'**
  String get nonogramDashboardStatFastest;

  /// No description provided for @nonogramDashboardStatTotalTime.
  ///
  /// In en, this message translates to:
  /// **'Total time'**
  String get nonogramDashboardStatTotalTime;

  /// No description provided for @nonogramDashboardRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recently solved'**
  String get nonogramDashboardRecentTitle;

  /// No description provided for @nonogramDashboardSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get nonogramDashboardSeeAll;

  /// No description provided for @nonogramDashboardRecentEmpty.
  ///
  /// In en, this message translates to:
  /// **'Solve your first puzzle to start your picture collection.'**
  String get nonogramDashboardRecentEmpty;

  /// No description provided for @nonogramDashboardAllDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'All puzzles solved!'**
  String get nonogramDashboardAllDoneTitle;

  /// No description provided for @nonogramDashboardAllDoneDesc.
  ///
  /// In en, this message translates to:
  /// **'You have completed all {total} puzzles. New puzzles are coming in the next update.'**
  String nonogramDashboardAllDoneDesc(int total);

  /// No description provided for @nonogramDurationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String nonogramDurationHoursMinutes(int hours, int minutes);

  /// No description provided for @nonogramHistoryBestTime.
  ///
  /// In en, this message translates to:
  /// **'Best {time}'**
  String nonogramHistoryBestTime(String time);

  /// No description provided for @nonogramPlayActionDashboard.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get nonogramPlayActionDashboard;

  /// No description provided for @appThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appThemeTitle;

  /// No description provided for @appThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appThemeLight;

  /// No description provided for @appThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appThemeDark;

  /// No description provided for @nonogramPlayModeFill.
  ///
  /// In en, this message translates to:
  /// **'Fill mode'**
  String get nonogramPlayModeFill;

  /// No description provided for @nonogramPlayModeMark.
  ///
  /// In en, this message translates to:
  /// **'Mark X mode'**
  String get nonogramPlayModeMark;

  /// No description provided for @nonogramSettingsRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart this level'**
  String get nonogramSettingsRestart;

  /// No description provided for @nonogramSettingsRestartConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restart this level?'**
  String get nonogramSettingsRestartConfirmTitle;

  /// No description provided for @nonogramSettingsRestartConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'All cells you have filled or marked will be cleared. Cells with a star (opened by hints or the wand) are kept.'**
  String get nonogramSettingsRestartConfirmMessage;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @nonogramSettingsRestartConfirm.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get nonogramSettingsRestartConfirm;

  /// No description provided for @nonogramTutorialTitle.
  ///
  /// In en, this message translates to:
  /// **'Beginner\'s guide'**
  String get nonogramTutorialTitle;

  /// No description provided for @nonogramTutorialSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get nonogramTutorialSkip;

  /// No description provided for @nonogramTutorialWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Pixel Nonogram!'**
  String get nonogramTutorialWelcomeTitle;

  /// No description provided for @nonogramTutorialWelcome.
  ///
  /// In en, this message translates to:
  /// **'Let\'s learn the basic rules with a small 5×5 puzzle.'**
  String get nonogramTutorialWelcome;

  /// No description provided for @nonogramTutorialInfoFree.
  ///
  /// In en, this message translates to:
  /// **'Free to play: every level is unlocked.'**
  String get nonogramTutorialInfoFree;

  /// No description provided for @nonogramTutorialInfoAds.
  ///
  /// In en, this message translates to:
  /// **'You can watch an ad (optional) for extra hints and magic wands. Sometimes an ad plays between levels.'**
  String get nonogramTutorialInfoAds;

  /// No description provided for @nonogramTutorialInfoPremium.
  ///
  /// In en, this message translates to:
  /// **'A one-time purchase turns off ads between levels and adds today-only hints and wands every time you check in.'**
  String get nonogramTutorialInfoPremium;

  /// No description provided for @nonogramTutorialStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get nonogramTutorialStart;

  /// No description provided for @nonogramTutorialSwitchToFill.
  ///
  /// In en, this message translates to:
  /// **'Puzzles are solved by filling in squares. Tap the button below to switch to fill mode.'**
  String get nonogramTutorialSwitchToFill;

  /// No description provided for @nonogramTutorialClueIsCount.
  ///
  /// In en, this message translates to:
  /// **'The number tells you how many squares in the row are filled. This row has 5, so fill them all!'**
  String get nonogramTutorialClueIsCount;

  /// No description provided for @nonogramTutorialDragNote.
  ///
  /// In en, this message translates to:
  /// **'Tip: you can drag your finger across the row to fill it in one go.'**
  String get nonogramTutorialDragNote;

  /// No description provided for @nonogramTutorialEdgeCell.
  ///
  /// In en, this message translates to:
  /// **'The last square is already filled. The block of 4 must include it, so there is only one way to place it: fill the 3 squares to its left.'**
  String get nonogramTutorialEdgeCell;

  /// No description provided for @nonogramTutorialMultipleClues.
  ///
  /// In en, this message translates to:
  /// **'More than one number means more than one block, with at least one empty square between them. 2 2 fits these 5 squares in only one way.'**
  String get nonogramTutorialMultipleClues;

  /// No description provided for @nonogramTutorialClueOrder.
  ///
  /// In en, this message translates to:
  /// **'Order matters too: 3 1 means the block of 3 comes first, then the block of 1.'**
  String get nonogramTutorialClueOrder;

  /// No description provided for @nonogramTutorialColumns.
  ///
  /// In en, this message translates to:
  /// **'Columns have numbers too, read from top to bottom. Switch to X mode to mark squares that must stay empty.'**
  String get nonogramTutorialColumns;

  /// No description provided for @nonogramTutorialMarkEmpty.
  ///
  /// In en, this message translates to:
  /// **'Columns with a ✓ already have all their squares. Mark their remaining empty squares with an X.'**
  String get nonogramTutorialMarkEmpty;

  /// No description provided for @nonogramTutorialOneCellLeft.
  ///
  /// In en, this message translates to:
  /// **'The 1 in the last row now has only one place left. Switch back to fill mode.'**
  String get nonogramTutorialOneCellLeft;

  /// No description provided for @nonogramTutorialFinish.
  ///
  /// In en, this message translates to:
  /// **'Fill the last square to finish the puzzle!'**
  String get nonogramTutorialFinish;

  /// No description provided for @nonogramTutorialDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Well done!'**
  String get nonogramTutorialDoneTitle;

  /// No description provided for @nonogramTutorialDone.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set! On big puzzles, drag with two fingers (or from the empty space outside the grid) to move the board; the app will remind you on your first big puzzle.'**
  String get nonogramTutorialDone;

  /// No description provided for @nonogramTutorialShowTechniques.
  ///
  /// In en, this message translates to:
  /// **'See solving techniques'**
  String get nonogramTutorialShowTechniques;

  /// No description provided for @nonogramTutorialPlay.
  ///
  /// In en, this message translates to:
  /// **'Start playing'**
  String get nonogramTutorialPlay;

  /// No description provided for @nonogramGuideTutorialCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn by playing'**
  String get nonogramGuideTutorialCardTitle;

  /// No description provided for @nonogramGuideTutorialCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Learn the rules, the controls and the main solving techniques step by step, by playing.'**
  String get nonogramGuideTutorialCardDesc;

  /// No description provided for @nonogramGuideRoutineTitle.
  ///
  /// In en, this message translates to:
  /// **'Where to start'**
  String get nonogramGuideRoutineTitle;

  /// No description provided for @nonogramGuideRoutineTip1.
  ///
  /// In en, this message translates to:
  /// **'Start with the big numbers. If a number is more than half its line, part of it is already certain (see technique 1 below).'**
  String get nonogramGuideRoutineTip1;

  /// No description provided for @nonogramGuideRoutineTip2.
  ///
  /// In en, this message translates to:
  /// **'Solve the easy lines first: 0 means the whole line is empty, and if the numbers plus one gap between each add up to the line\'s length, it fits only one way.'**
  String get nonogramGuideRoutineTip2;

  /// No description provided for @nonogramGuideRoutineTip3.
  ///
  /// In en, this message translates to:
  /// **'Mark squares you know are empty with X. An X is as useful as a filled square.'**
  String get nonogramGuideRoutineTip3;

  /// No description provided for @nonogramGuideRoutineTip4.
  ///
  /// In en, this message translates to:
  /// **'Go back and forth between rows and columns. Every square you solve is a new clue for the line that crosses it.'**
  String get nonogramGuideRoutineTip4;

  /// No description provided for @nonogramGuideRoutineTip5.
  ///
  /// In en, this message translates to:
  /// **'Never guess. When you\'re stuck, look for the line with the fewest unknown squares, or use a hint.'**
  String get nonogramGuideRoutineTip5;

  /// No description provided for @nonogramGuideExample.
  ///
  /// In en, this message translates to:
  /// **'Example {number}'**
  String nonogramGuideExample(int number);

  /// No description provided for @nonogramGuideExampleSingle.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get nonogramGuideExampleSingle;

  /// No description provided for @nonogramGuideLegendTitle.
  ///
  /// In en, this message translates to:
  /// **'How to read the pictures'**
  String get nonogramGuideLegendTitle;

  /// No description provided for @nonogramGuideLegendFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled square'**
  String get nonogramGuideLegendFilled;

  /// No description provided for @nonogramGuideLegendTrial.
  ///
  /// In en, this message translates to:
  /// **'Trying a block position'**
  String get nonogramGuideLegendTrial;

  /// No description provided for @nonogramGuideLegendCross.
  ///
  /// In en, this message translates to:
  /// **'Empty square (X)'**
  String get nonogramGuideLegendCross;

  /// No description provided for @nonogramGuideLegendResult.
  ///
  /// In en, this message translates to:
  /// **'What you can deduce'**
  String get nonogramGuideLegendResult;

  /// No description provided for @nonogramGuideMethodLineDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Finished lines'**
  String get nonogramGuideMethodLineDoneTitle;

  /// No description provided for @nonogramGuideMethodLineDoneDesc.
  ///
  /// In en, this message translates to:
  /// **'When all the blocks of a line are in place, every other square in it is empty: mark them with X. A line with the number 0 is empty from the start.'**
  String get nonogramGuideMethodLineDoneDesc;

  /// No description provided for @nonogramPlayInfoHide.
  ///
  /// In en, this message translates to:
  /// **'Hide level info'**
  String get nonogramPlayInfoHide;

  /// No description provided for @nonogramPlayWandLabel.
  ///
  /// In en, this message translates to:
  /// **'Magic wand'**
  String get nonogramPlayWandLabel;

  /// No description provided for @nonogramPlayUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get nonogramPlayUndo;

  /// No description provided for @nonogramPlayDragTip.
  ///
  /// In en, this message translates to:
  /// **'Drag your finger across squares to fill several at once.'**
  String get nonogramPlayDragTip;

  /// No description provided for @nonogramPlayWandSelectPrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap the clues of the row or column to reveal'**
  String get nonogramPlayWandSelectPrompt;

  /// No description provided for @nonogramPlayWandRowSolved.
  ///
  /// In en, this message translates to:
  /// **'This row is already correct. Pick another row or column.'**
  String get nonogramPlayWandRowSolved;

  /// No description provided for @nonogramPlayWandColSolved.
  ///
  /// In en, this message translates to:
  /// **'This column is already correct. Pick another row or column.'**
  String get nonogramPlayWandColSolved;

  /// No description provided for @nonogramSettingsControlsGuide.
  ///
  /// In en, this message translates to:
  /// **'Controls guide'**
  String get nonogramSettingsControlsGuide;

  /// No description provided for @nonogramCoachSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get nonogramCoachSkip;

  /// No description provided for @nonogramCoachNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nonogramCoachNext;

  /// No description provided for @nonogramCoachDone.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get nonogramCoachDone;

  /// No description provided for @nonogramCoachStep.
  ///
  /// In en, this message translates to:
  /// **'{current}/{total}'**
  String nonogramCoachStep(int current, int total);

  /// No description provided for @nonogramCoachHintTitle.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get nonogramCoachHintTitle;

  /// No description provided for @nonogramCoachHintBody.
  ///
  /// In en, this message translates to:
  /// **'Fills 5 correct squares for you (squares that should be filled but aren\'t yet), picked at random across the board. They get a star: they can\'t be changed and are kept even if you restart. You get 3 per puzzle.'**
  String get nonogramCoachHintBody;

  /// No description provided for @nonogramCoachWandTitle.
  ///
  /// In en, this message translates to:
  /// **'Magic wand'**
  String get nonogramCoachWandTitle;

  /// No description provided for @nonogramCoachWandBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the wand, then tap the clues of any row or column: the answer for that whole line is revealed and marked with a star, kept even if you restart. You get 1 per puzzle.'**
  String get nonogramCoachWandBody;

  /// No description provided for @nonogramCoachModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Fill or X'**
  String get nonogramCoachModeTitle;

  /// No description provided for @nonogramCoachModeBody.
  ///
  /// In en, this message translates to:
  /// **'Choose what a tap does: fill the square, or mark it with an X to remember it is empty. Tap the button to switch.'**
  String get nonogramCoachModeBody;

  /// No description provided for @nonogramCoachDragTitle.
  ///
  /// In en, this message translates to:
  /// **'Drag to fill many squares'**
  String get nonogramCoachDragTitle;

  /// No description provided for @nonogramCoachDragBody.
  ///
  /// In en, this message translates to:
  /// **'Put your finger on a square and slide it across others: every square you pass is filled (or marked with X in X mode) in one go. Start on a filled square to clear the squares you pass instead.'**
  String get nonogramCoachDragBody;

  /// No description provided for @nonogramCoachLongPressTitle.
  ///
  /// In en, this message translates to:
  /// **'Press and hold for the opposite'**
  String get nonogramCoachLongPressTitle;

  /// No description provided for @nonogramCoachLongPressBody.
  ///
  /// In en, this message translates to:
  /// **'Press and hold a square to do the opposite of the current mode: X while filling, fill while marking. A short vibration means it\'s done and you can let go.'**
  String get nonogramCoachLongPressBody;

  /// No description provided for @nonogramCoachRotateTitle.
  ///
  /// In en, this message translates to:
  /// **'Landscape mode'**
  String get nonogramCoachRotateTitle;

  /// No description provided for @nonogramCoachRotateBody.
  ///
  /// In en, this message translates to:
  /// **'Tap to turn the board sideways, handy for wide puzzles; the buttons move to the sides. Tap again to go back to portrait.'**
  String get nonogramCoachRotateBody;

  /// No description provided for @nonogramCoachScrollTitle.
  ///
  /// In en, this message translates to:
  /// **'Moving around big puzzles'**
  String get nonogramCoachScrollTitle;

  /// No description provided for @nonogramCoachScrollBody.
  ///
  /// In en, this message translates to:
  /// **'Big puzzles don\'t fit on screen: drag with two fingers, or drag from the empty space outside the grid to move the board. Drag on the clues to see hidden numbers (the \"+N\" in the corner shows how many).'**
  String get nonogramCoachScrollBody;

  /// No description provided for @nonogramTutorialRulesDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'You know the rules!'**
  String get nonogramTutorialRulesDoneTitle;

  /// No description provided for @nonogramTutorialRulesDone.
  ///
  /// In en, this message translates to:
  /// **'Next, let\'s practice the controls and helpers on another puzzle: drag to fill quickly, press and hold to mark, hints and the magic wand.'**
  String get nonogramTutorialRulesDone;

  /// No description provided for @nonogramTutorialContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get nonogramTutorialContinue;

  /// No description provided for @nonogramTutorialLater.
  ///
  /// In en, this message translates to:
  /// **'Later, just play'**
  String get nonogramTutorialLater;

  /// No description provided for @nonogramTutorialDragRow.
  ///
  /// In en, this message translates to:
  /// **'Tip: drag your finger across squares to fill them in one go. The top row has 5, so drag across the whole row!'**
  String get nonogramTutorialDragRow;

  /// No description provided for @nonogramTutorialLongPressMark.
  ///
  /// In en, this message translates to:
  /// **'1 1 1 fits these 5 squares exactly, so the 2nd and 4th squares must be empty. No need to switch modes: press and hold each one to mark it with an X. A short vibration means it\'s done.'**
  String get nonogramTutorialLongPressMark;

  /// No description provided for @nonogramTutorialUseHint.
  ///
  /// In en, this message translates to:
  /// **'Stuck? Tap the Hint button and the app fills 5 correct squares at random. You get 3 per puzzle.'**
  String get nonogramTutorialUseHint;

  /// No description provided for @nonogramTutorialActivateWand.
  ///
  /// In en, this message translates to:
  /// **'The hint filled 5 squares marked with a star: they\'re locked and kept even if you restart. To reveal a whole row or column of your choice, use the magic wand: tap the wand button.'**
  String get nonogramTutorialActivateWand;

  /// No description provided for @nonogramTutorialPickWandLine.
  ///
  /// In en, this message translates to:
  /// **'Now tap the clues of the bottom row to reveal that row. You get 1 wand per puzzle.'**
  String get nonogramTutorialPickWandLine;

  /// No description provided for @nonogramTutorialFinishTools.
  ///
  /// In en, this message translates to:
  /// **'Fill the remaining squares to finish. Drag down a column to fill faster.'**
  String get nonogramTutorialFinishTools;

  /// No description provided for @nonogramTutorialToolsDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Controls mastered!'**
  String get nonogramTutorialToolsDoneTitle;

  /// No description provided for @nonogramTutorialToolsDone.
  ///
  /// In en, this message translates to:
  /// **'Real puzzles are bigger, and most lines can\'t be solved at a glance. Next, learn the solving techniques on an 8×8 puzzle.'**
  String get nonogramTutorialToolsDone;

  /// No description provided for @nonogramTutorialOverlapSingle.
  ///
  /// In en, this message translates to:
  /// **'Look for big numbers first. The 6 fits these 8 squares in 3 ways, and each one blinks in turn. Squares lit in every way are filled for sure: fill the 4 in the yellow frame.'**
  String get nonogramTutorialOverlapSingle;

  /// No description provided for @nonogramTutorialOverlapMulti.
  ///
  /// In en, this message translates to:
  /// **'Same with several numbers: 3 3 needs at least 7 squares (3 + gap + 3), so it fits in only 3 ways. Fill the squares lit in all 3.'**
  String get nonogramTutorialOverlapMulti;

  /// No description provided for @nonogramTutorialFullRow.
  ///
  /// In en, this message translates to:
  /// **'8 in 8 squares: the whole row is filled. Drag across it.'**
  String get nonogramTutorialFullRow;

  /// No description provided for @nonogramTutorialZeroRow.
  ///
  /// In en, this message translates to:
  /// **'0 means the row has no filled squares at all. Switch to X mode.'**
  String get nonogramTutorialZeroRow;

  /// No description provided for @nonogramTutorialMarkZeroRow.
  ///
  /// In en, this message translates to:
  /// **'Mark the whole bottom row with X. X\'s matter: they show the columns where blocks can\'t go.'**
  String get nonogramTutorialMarkZeroRow;

  /// No description provided for @nonogramTutorialOutOfReach.
  ///
  /// In en, this message translates to:
  /// **'Now the columns. Column 2 is one block of 3 that must cover its 2 filled squares, so it fits in only 2 ways. Squares never lit can\'t be reached: mark them with X, and the same in column 7.'**
  String get nonogramTutorialOutOfReach;

  /// No description provided for @nonogramTutorialBackToFill.
  ///
  /// In en, this message translates to:
  /// **'Look at column 3: it needs 7. Switch back to fill mode.'**
  String get nonogramTutorialBackToFill;

  /// No description provided for @nonogramTutorialExactSpace.
  ///
  /// In en, this message translates to:
  /// **'The X at the bottom leaves exactly 7 squares for the 7, so fill them all. Column 6 works the same way.'**
  String get nonogramTutorialExactSpace;

  /// No description provided for @nonogramTutorialFinishTechniques.
  ///
  /// In en, this message translates to:
  /// **'That\'s the routine: solve what you can in the rows, then in the columns, and repeat. Finish the mushroom on your own!'**
  String get nonogramTutorialFinishTechniques;

  /// No description provided for @nonogramPlayHintNothingToFill.
  ///
  /// In en, this message translates to:
  /// **'Every square that should be filled already is. Check for extra filled squares.'**
  String get nonogramPlayHintNothingToFill;

  /// No description provided for @settingsSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get settingsSound;

  /// No description provided for @settingsLicenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get settingsLicenses;

  /// No description provided for @meMoreGames.
  ///
  /// In en, this message translates to:
  /// **'More games by chauvb.dev'**
  String get meMoreGames;

  /// No description provided for @licensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licensesTitle;

  /// No description provided for @licensesLevelArtHeading.
  ///
  /// In en, this message translates to:
  /// **'Puzzles'**
  String get licensesLevelArtHeading;

  /// No description provided for @licensesLevelArtIntro.
  ///
  /// In en, this message translates to:
  /// **'The puzzles come from these sources. Icon sets were scaled down, converted to black and white and edited so every puzzle can be solved; the nonogram collections are used as they are.'**
  String get licensesLevelArtIntro;

  /// No description provided for @licensesFontHeading.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get licensesFontHeading;

  /// No description provided for @licensesSoftwareButton.
  ///
  /// In en, this message translates to:
  /// **'Open-source software licenses'**
  String get licensesSoftwareButton;

  /// No description provided for @licensesBy.
  ///
  /// In en, this message translates to:
  /// **'By {author}'**
  String licensesBy(String author);

  /// No description provided for @licensesLevelCount.
  ///
  /// In en, this message translates to:
  /// **'{count} puzzles'**
  String licensesLevelCount(int count);

  /// No description provided for @adRewardNotReady.
  ///
  /// In en, this message translates to:
  /// **'The ad isn\'t ready yet. Please try again in a few minutes.'**
  String get adRewardNotReady;

  /// No description provided for @settingsAdPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Ad privacy'**
  String get settingsAdPrivacy;

  /// No description provided for @ratingTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying Pixel Nonogram?'**
  String get ratingTitle;

  /// No description provided for @ratingMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap a star to rate the game.'**
  String get ratingMessage;

  /// No description provided for @ratingLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get ratingLater;

  /// No description provided for @ratingSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get ratingSubmit;

  /// No description provided for @ratingThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your feedback! We\'ll keep making the game better.'**
  String get ratingThanks;

  /// No description provided for @ratingStarLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} stars'**
  String ratingStarLabel(int count);

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get settingsLanguageSystem;

  /// No description provided for @premiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Play without ads'**
  String get premiumTitle;

  /// No description provided for @premiumBenefitNoAds.
  ///
  /// In en, this message translates to:
  /// **'No more ads between levels'**
  String get premiumBenefitNoAds;

  /// No description provided for @premiumBenefitDaily.
  ///
  /// In en, this message translates to:
  /// **'2 hints and 1 magic wand each day you check in'**
  String get premiumBenefitDaily;

  /// No description provided for @premiumBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy · {price}'**
  String premiumBuy(String price);

  /// No description provided for @premiumOneTime.
  ///
  /// In en, this message translates to:
  /// **'One-time payment via Google Play'**
  String get premiumOneTime;

  /// No description provided for @premiumActiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Ad-free pack active'**
  String get premiumActiveTitle;

  /// No description provided for @premiumActiveDaily.
  ///
  /// In en, this message translates to:
  /// **'Check in every day to get 2 hints and 1 magic wand for that day.'**
  String get premiumActiveDaily;

  /// No description provided for @premiumPurchased.
  ///
  /// In en, this message translates to:
  /// **'Thank you! Ads between levels are now off.'**
  String get premiumPurchased;

  /// No description provided for @premiumPending.
  ///
  /// In en, this message translates to:
  /// **'Your payment is pending. The pack turns on as soon as it goes through.'**
  String get premiumPending;

  /// No description provided for @premiumFailed.
  ///
  /// In en, this message translates to:
  /// **'The purchase didn\'t go through. Please try again.'**
  String get premiumFailed;

  /// No description provided for @checkInTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily check-in'**
  String get checkInTitle;

  /// No description provided for @checkInAction.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get checkInAction;

  /// No description provided for @checkInCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Checked in!'**
  String get checkInCheckedIn;

  /// No description provided for @checkInReceived.
  ///
  /// In en, this message translates to:
  /// **'You got {rewards}.'**
  String checkInReceived(String rewards);

  /// No description provided for @rewardHints.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hint} other{{count} hints}}'**
  String rewardHints(int count);

  /// No description provided for @rewardWands.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 magic wand} other{{count} magic wands}}'**
  String rewardWands(int count);

  /// No description provided for @rewardTodayOnly.
  ///
  /// In en, this message translates to:
  /// **'{reward} (today only)'**
  String rewardTodayOnly(String reward);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get navMe;

  /// No description provided for @meHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get meHelp;

  /// No description provided for @meMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get meMore;

  /// No description provided for @checkInTodayButton.
  ///
  /// In en, this message translates to:
  /// **'Check in today'**
  String get checkInTodayButton;

  /// No description provided for @checkInGiftToday.
  ///
  /// In en, this message translates to:
  /// **'Gift today!'**
  String get checkInGiftToday;

  /// No description provided for @checkInGiftCollect.
  ///
  /// In en, this message translates to:
  /// **'Collect'**
  String get checkInGiftCollect;

  /// No description provided for @checkInGiftDouble.
  ///
  /// In en, this message translates to:
  /// **'Collect x2'**
  String get checkInGiftDouble;

  /// No description provided for @checkInStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'{count}-day streak'**
  String checkInStreakTitle(int count);

  /// No description provided for @checkInStreakDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String checkInStreakDays(int count);

  /// No description provided for @checkInStreakMakeUp.
  ///
  /// In en, this message translates to:
  /// **'Make up {missed, plural, =1{1 missed day} other{{missed} missed days}} to grow your streak to {days}'**
  String checkInStreakMakeUp(int missed, String days);

  /// No description provided for @checkInStreakKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Check in every day to keep your streak'**
  String get checkInStreakKeepGoing;

  /// No description provided for @checkInStreakAllDone.
  ///
  /// In en, this message translates to:
  /// **'You got every streak gift this month!'**
  String get checkInStreakAllDone;

  /// No description provided for @checkInStreakDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more day for a gift} other{{count} more days for a gift}}'**
  String checkInStreakDaysLeft(int count);

  /// No description provided for @checkInLegendChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get checkInLegendChecked;

  /// No description provided for @checkInLegendMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get checkInLegendMissed;

  /// No description provided for @checkInLegendFuture.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get checkInLegendFuture;

  /// No description provided for @checkInGiftStreak.
  ///
  /// In en, this message translates to:
  /// **'{count}-day streak gift'**
  String checkInGiftStreak(int count);

  /// No description provided for @checkInMakeUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Make up {date}?'**
  String checkInMakeUpTitle(String date);

  /// No description provided for @checkInMakeUpBody.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to make up this day. Your streak will be joined back up.'**
  String get checkInMakeUpBody;

  /// No description provided for @checkInMakeUpWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch ad'**
  String get checkInMakeUpWatch;

  /// No description provided for @checkInMadeUp.
  ///
  /// In en, this message translates to:
  /// **'Made up {date}'**
  String checkInMadeUp(String date);

  /// No description provided for @dashboardDailyReminder.
  ///
  /// In en, this message translates to:
  /// **'You have {rewards} that will expire in {time}. Use them now so they don\'t go to waste.'**
  String dashboardDailyReminder(String rewards, String time);

  /// No description provided for @premiumViewBenefits.
  ///
  /// In en, this message translates to:
  /// **'See what\'s included'**
  String get premiumViewBenefits;

  /// No description provided for @premiumBenefitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pack benefits'**
  String get premiumBenefitsTitle;

  /// No description provided for @premiumBenefitsTagline.
  ///
  /// In en, this message translates to:
  /// **'Buy once to remove ads between levels and get daily helper rewards, forever on your account.'**
  String get premiumBenefitsTagline;

  /// No description provided for @premiumBenefitsOneTime.
  ///
  /// In en, this message translates to:
  /// **'one-time'**
  String get premiumBenefitsOneTime;

  /// No description provided for @premiumWhatYouGet.
  ///
  /// In en, this message translates to:
  /// **'What you get'**
  String get premiumWhatYouGet;

  /// No description provided for @premiumPerkNoAdsTitle.
  ///
  /// In en, this message translates to:
  /// **'No ads between levels'**
  String get premiumPerkNoAdsTitle;

  /// No description provided for @premiumPerkNoAdsBody.
  ///
  /// In en, this message translates to:
  /// **'No more full-screen ads between puzzles. Move from one level to the next without a break.'**
  String get premiumPerkNoAdsBody;

  /// No description provided for @premiumPerkDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily check-in rewards'**
  String get premiumPerkDailyTitle;

  /// No description provided for @premiumPerkDailyBody.
  ///
  /// In en, this message translates to:
  /// **'Each check-in gives you 2 extra hints and 1 magic wand for that day, on top of the usual milestone rewards.'**
  String get premiumPerkDailyBody;

  /// No description provided for @premiumItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'What the power-ups do'**
  String get premiumItemsTitle;

  /// No description provided for @powerUpHintName.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get powerUpHintName;

  /// No description provided for @powerUpHintTagline.
  ///
  /// In en, this message translates to:
  /// **'Reveals one correct cell you pick'**
  String get powerUpHintTagline;

  /// No description provided for @powerUpHintDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the lightbulb, then pick the spot you are unsure about. The app fills in one correct cell, filled or marked empty, to get you unstuck.'**
  String get powerUpHintDesc;

  /// No description provided for @powerUpWandName.
  ///
  /// In en, this message translates to:
  /// **'Magic wand'**
  String get powerUpWandName;

  /// No description provided for @powerUpWandTagline.
  ///
  /// In en, this message translates to:
  /// **'Solves a whole row or column'**
  String get powerUpWandTagline;

  /// No description provided for @powerUpWandDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the wand to turn on select mode, then tap the clue numbers of a row or column. The app reveals that whole row or column. Stronger than a single-cell hint.'**
  String get powerUpWandDesc;

  /// No description provided for @powerUpStatesTitle.
  ///
  /// In en, this message translates to:
  /// **'The icon shows the use type'**
  String get powerUpStatesTitle;

  /// No description provided for @powerUpStatesLead.
  ///
  /// In en, this message translates to:
  /// **'The number in the corner is your total uses left. A time-limited use turns the icon gold with a small clock:'**
  String get powerUpStatesLead;

  /// No description provided for @powerUpTimeLimited.
  ///
  /// In en, this message translates to:
  /// **'Time-limited'**
  String get powerUpTimeLimited;

  /// No description provided for @powerUpTimeLimitedDesc.
  ///
  /// In en, this message translates to:
  /// **'Gold icon with a clock. From the pack\'s daily check-in reward. Expires at the end of the day.'**
  String get powerUpTimeLimitedDesc;

  /// No description provided for @powerUpPermanent.
  ///
  /// In en, this message translates to:
  /// **'Permanent'**
  String get powerUpPermanent;

  /// No description provided for @powerUpPermanentDesc.
  ///
  /// In en, this message translates to:
  /// **'Normal icon with a blue badge. Milestone and starter uses. Never expire.'**
  String get powerUpPermanentDesc;

  /// No description provided for @powerUpSpendOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Which uses are spent first?'**
  String get powerUpSpendOrderTitle;

  /// No description provided for @powerUpSpendOrderHeading.
  ///
  /// In en, this message translates to:
  /// **'Time-limited uses are spent first'**
  String get powerUpSpendOrderHeading;

  /// No description provided for @powerUpSpendOrderBody.
  ///
  /// In en, this message translates to:
  /// **'Daily uses expire at the end of the day, so a hint or wand spends your daily uses first and only uses your permanent ones once the daily uses run out. Nothing goes to waste.'**
  String get powerUpSpendOrderBody;

  /// No description provided for @powerUpSpendDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily uses'**
  String get powerUpSpendDaily;

  /// No description provided for @powerUpSpendPermanent.
  ///
  /// In en, this message translates to:
  /// **'Permanent uses'**
  String get powerUpSpendPermanent;

  /// No description provided for @premiumBenefitsFootnote.
  ///
  /// In en, this message translates to:
  /// **'Daily uses do not roll over to the next day. Milestone check-in rewards are permanent uses and build up as normal.'**
  String get premiumBenefitsFootnote;

  /// No description provided for @dashboardDailyReminderBoth.
  ///
  /// In en, this message translates to:
  /// **'{hints} and {wands}'**
  String dashboardDailyReminderBoth(String hints, String wands);

  /// No description provided for @playClockPause.
  ///
  /// In en, this message translates to:
  /// **'Pause timer'**
  String get playClockPause;

  /// No description provided for @playClockResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get playClockResume;

  /// No description provided for @playClockPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get playClockPausedTitle;

  /// No description provided for @playClockPausedBody.
  ///
  /// In en, this message translates to:
  /// **'The board is hidden while the timer is paused. The timer also stops on its own when you leave the puzzle or close the app.'**
  String get playClockPausedBody;

  /// No description provided for @settingsShowClock.
  ///
  /// In en, this message translates to:
  /// **'Show timer'**
  String get settingsShowClock;

  /// No description provided for @nonogramFinaleTitle.
  ///
  /// In en, this message translates to:
  /// **'You solved all {total} puzzles!'**
  String nonogramFinaleTitle(int total);

  /// No description provided for @nonogramFinaleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every picture available so far is complete.'**
  String get nonogramFinaleSubtitle;

  /// No description provided for @nonogramFinaleCollectionCaption.
  ///
  /// In en, this message translates to:
  /// **'Your collection of {total} pictures'**
  String nonogramFinaleCollectionCaption(int total);

  /// No description provided for @nonogramFinaleTotalTime.
  ///
  /// In en, this message translates to:
  /// **'{time} in total'**
  String nonogramFinaleTotalTime(String time);

  /// No description provided for @nonogramFinaleBestTime.
  ///
  /// In en, this message translates to:
  /// **'Best {time}'**
  String nonogramFinaleBestTime(String time);

  /// No description provided for @nonogramFinaleComingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'New puzzles are on the way'**
  String get nonogramFinaleComingSoonTitle;

  /// No description provided for @nonogramFinaleComingSoonDesc.
  ///
  /// In en, this message translates to:
  /// **'More puzzles will arrive in upcoming app updates. Update the app when a new version is out to keep playing.'**
  String get nonogramFinaleComingSoonDesc;

  /// No description provided for @nonogramFinaleViewCollection.
  ///
  /// In en, this message translates to:
  /// **'View collection'**
  String get nonogramFinaleViewCollection;

  /// No description provided for @createTitle.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get createTitle;

  /// No description provided for @createSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Draw your own levels and share them with friends'**
  String get createSubtitle;

  /// No description provided for @createNewLevel.
  ///
  /// In en, this message translates to:
  /// **'New level'**
  String get createNewLevel;

  /// No description provided for @createScanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get createScanQr;

  /// No description provided for @createTabMine.
  ///
  /// In en, this message translates to:
  /// **'Mine ({count})'**
  String createTabMine(int count);

  /// No description provided for @createTabReceived.
  ///
  /// In en, this message translates to:
  /// **'Received ({count})'**
  String createTabReceived(int count);

  /// No description provided for @createStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get createStatusDraft;

  /// No description provided for @createStatusChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked'**
  String get createStatusChecked;

  /// No description provided for @createStatusNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get createStatusNew;

  /// No description provided for @createStatusPlaying.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get createStatusPlaying;

  /// No description provided for @createStatusSolved.
  ///
  /// In en, this message translates to:
  /// **'Solved'**
  String get createStatusSolved;

  /// No description provided for @createNoRewardsNote.
  ///
  /// In en, this message translates to:
  /// **'Custom levels earn no rewards and don\'t count toward level progress.'**
  String get createNoRewardsNote;

  /// No description provided for @createEmptyMine.
  ///
  /// In en, this message translates to:
  /// **'No levels yet. Tap New level to draw one.'**
  String get createEmptyMine;

  /// No description provided for @createEmptyReceived.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Scan a friend\'s QR code to play their level.'**
  String get createEmptyReceived;

  /// No description provided for @createDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\"?'**
  String createDeleteTitle(String title);

  /// No description provided for @createDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The level is removed from this phone and can\'t be restored.'**
  String get createDeleteBody;

  /// No description provided for @createDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get createDeleteAction;

  /// No description provided for @createShareAction.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get createShareAction;

  /// No description provided for @createEditorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New level'**
  String get createEditorNewTitle;

  /// No description provided for @createShrinkHint.
  ///
  /// In en, this message translates to:
  /// **'The level shrinks to fit your picture when saved.'**
  String get createShrinkHint;

  /// No description provided for @createHideHint.
  ///
  /// In en, this message translates to:
  /// **'Hide tip'**
  String get createHideHint;

  /// No description provided for @createDraftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved'**
  String get createDraftSaved;

  /// No description provided for @createSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get createSaveDraft;

  /// No description provided for @createToolPen.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get createToolPen;

  /// No description provided for @createClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get createClearAll;

  /// No description provided for @createToolMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get createToolMove;

  /// No description provided for @createUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get createUndo;

  /// No description provided for @createRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get createRedo;

  /// No description provided for @createCheckAction.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get createCheckAction;

  /// No description provided for @createGuideAction.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get createGuideAction;

  /// No description provided for @createGuidePenTitle.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get createGuidePenTitle;

  /// No description provided for @createGuidePenBody.
  ///
  /// In en, this message translates to:
  /// **'Tap or drag to fill cells. Start a drag on a filled cell to erase the cells you pass over.'**
  String get createGuidePenBody;

  /// No description provided for @createGuideMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get createGuideMoveTitle;

  /// No description provided for @createGuideMoveBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the hand, then drag with one finger to move the canvas. Two fingers always move it; pinch to zoom.'**
  String get createGuideMoveBody;

  /// No description provided for @createGuideEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear, undo, redo'**
  String get createGuideEditTitle;

  /// No description provided for @createGuideEditBody.
  ///
  /// In en, this message translates to:
  /// **'The eraser clears the whole picture in one step. Undo brings strokes back one at a time, even after clearing; Redo goes forward again.'**
  String get createGuideEditBody;

  /// No description provided for @createGuideNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Level name'**
  String get createGuideNameTitle;

  /// No description provided for @createGuideNameBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the name to set or change the level name and your name.'**
  String get createGuideNameBody;

  /// No description provided for @createGuideCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get createGuideCheckTitle;

  /// No description provided for @createGuideCheckBody.
  ///
  /// In en, this message translates to:
  /// **'Solves the level with row and column logic. Cells friends would have to guess get a yellow outline: pin a few of them or change the picture.'**
  String get createGuideCheckBody;

  /// No description provided for @createGuideSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save and share'**
  String get createGuideSaveTitle;

  /// No description provided for @createGuideSaveBody.
  ///
  /// In en, this message translates to:
  /// **'Save draft to keep drawing later. Share checks the level, saves it and makes a QR code for friends to scan. The level shrinks to fit your picture when saved.'**
  String get createGuideSaveBody;

  /// No description provided for @createCheckPassed.
  ///
  /// In en, this message translates to:
  /// **'Solvable with logic. Ready to share!'**
  String get createCheckPassed;

  /// No description provided for @createGuessCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Friends would have to guess here'**
  String get createGuessCheckTitle;

  /// No description provided for @createPinCells.
  ///
  /// In en, this message translates to:
  /// **'Pin cells'**
  String get createPinCells;

  /// No description provided for @createChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking the level'**
  String get createChecking;

  /// No description provided for @createCheckingDetail.
  ///
  /// In en, this message translates to:
  /// **'Solving with row and column logic'**
  String get createCheckingDetail;

  /// No description provided for @createEmptyCanvas.
  ///
  /// In en, this message translates to:
  /// **'Draw something first.'**
  String get createEmptyCanvas;

  /// No description provided for @createIssueTooSmall.
  ///
  /// In en, this message translates to:
  /// **'Make the picture at least {min} cells wide and tall.'**
  String createIssueTooSmall(int min);

  /// No description provided for @createIssueTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The picture can be at most {max} × {max} cells.'**
  String createIssueTooLarge(int max);

  /// No description provided for @createGuessCount.
  ///
  /// In en, this message translates to:
  /// **'{count} cells need guessing'**
  String createGuessCount(int count);

  /// No description provided for @createGuessTitle.
  ///
  /// In en, this message translates to:
  /// **'Not shared yet: friends would have to guess'**
  String get createGuessTitle;

  /// No description provided for @createGuessBody.
  ///
  /// In en, this message translates to:
  /// **'Cells outlined in yellow can\'t be worked out from the row and column clues. Pin {count} cells for players and keep sharing, or edit the picture there.'**
  String createGuessBody(int count);

  /// No description provided for @createGuessLegend.
  ///
  /// In en, this message translates to:
  /// **'Needs guessing'**
  String get createGuessLegend;

  /// No description provided for @createPinLegend.
  ///
  /// In en, this message translates to:
  /// **'Will be pinned'**
  String get createPinLegend;

  /// No description provided for @createPinAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Pin and continue'**
  String get createPinAndContinue;

  /// No description provided for @createEditPicture.
  ///
  /// In en, this message translates to:
  /// **'Edit picture'**
  String get createEditPicture;

  /// No description provided for @createPinLimit.
  ///
  /// In en, this message translates to:
  /// **'Up to {max} pinned cells for this level.'**
  String createPinLimit(int max);

  /// No description provided for @createCannotPin.
  ///
  /// In en, this message translates to:
  /// **'Even with pinned cells, this picture would need guessing. Try making it simpler.'**
  String get createCannotPin;

  /// No description provided for @createLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving?'**
  String get createLeaveTitle;

  /// No description provided for @createLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'Your unsaved changes will be lost.'**
  String get createLeaveBody;

  /// No description provided for @createLeaveAction.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get createLeaveAction;

  /// No description provided for @createNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Name your level'**
  String get createNameTitle;

  /// No description provided for @createNameDescription.
  ///
  /// In en, this message translates to:
  /// **'Friends see this name when they scan the QR code.'**
  String get createNameDescription;

  /// No description provided for @createNameLevel.
  ///
  /// In en, this message translates to:
  /// **'Level name'**
  String get createNameLevel;

  /// No description provided for @createNameLevelHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. My cat'**
  String get createNameLevelHint;

  /// No description provided for @createNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get createNameRequired;

  /// No description provided for @createNameMissing.
  ///
  /// In en, this message translates to:
  /// **'Enter a name to save'**
  String get createNameMissing;

  /// No description provided for @createNameAuthor.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get createNameAuthor;

  /// No description provided for @createNameAuthorHint.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get createNameAuthorHint;

  /// No description provided for @createNameAuthorNote.
  ///
  /// In en, this message translates to:
  /// **'Remembered for next time'**
  String get createNameAuthorNote;

  /// No description provided for @createShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share level'**
  String get createShareTitle;

  /// No description provided for @createShareSaved.
  ///
  /// In en, this message translates to:
  /// **'Checked and saved to your levels'**
  String get createShareSaved;

  /// No description provided for @createBy.
  ///
  /// In en, this message translates to:
  /// **'by {name}'**
  String createBy(String name);

  /// No description provided for @createShareHowTo.
  ///
  /// In en, this message translates to:
  /// **'Friends open Pixel Nonogram › Create › Scan QR to play. They can scan this screen or a saved image.'**
  String get createShareHowTo;

  /// No description provided for @createSaveQrImage.
  ///
  /// In en, this message translates to:
  /// **'Save QR image'**
  String get createSaveQrImage;

  /// No description provided for @createQrSaved.
  ///
  /// In en, this message translates to:
  /// **'QR image saved to your photos'**
  String get createQrSaved;

  /// No description provided for @createQrSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the image. Check photo access in Settings.'**
  String get createQrSaveFailed;

  /// No description provided for @createDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get createDone;

  /// No description provided for @createScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan level QR'**
  String get createScanTitle;

  /// No description provided for @createScanHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at a level QR code. Codes shown on another phone work too.'**
  String get createScanHint;

  /// No description provided for @createPickImage.
  ///
  /// In en, this message translates to:
  /// **'Choose QR image from photos'**
  String get createPickImage;

  /// No description provided for @createFlash.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get createFlash;

  /// No description provided for @createScanNoCode.
  ///
  /// In en, this message translates to:
  /// **'No QR code found in this image.'**
  String get createScanNoCode;

  /// No description provided for @createScanNotLevel.
  ///
  /// In en, this message translates to:
  /// **'This QR code is not a Pixel Nonogram level.'**
  String get createScanNotLevel;

  /// No description provided for @createScanUpdate.
  ///
  /// In en, this message translates to:
  /// **'This level needs a newer version of the app.'**
  String get createScanUpdate;

  /// No description provided for @createScanBroken.
  ///
  /// In en, this message translates to:
  /// **'This code is damaged. Ask your friend to share it again.'**
  String get createScanBroken;

  /// No description provided for @createScanInvalid.
  ///
  /// In en, this message translates to:
  /// **'This level breaks the level rules and can\'t be played.'**
  String get createScanInvalid;

  /// No description provided for @createScanOwn.
  ///
  /// In en, this message translates to:
  /// **'That\'s one of your own levels.'**
  String get createScanOwn;

  /// No description provided for @createScanNoCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera unavailable. Allow camera access in Settings, or choose a QR image from your photos.'**
  String get createScanNoCamera;

  /// No description provided for @createReceivedFrom.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you a level'**
  String createReceivedFrom(String name);

  /// No description provided for @createReceivedAnon.
  ///
  /// In en, this message translates to:
  /// **'You received a level'**
  String get createReceivedAnon;

  /// No description provided for @createAlreadyReceived.
  ///
  /// In en, this message translates to:
  /// **'You already have this level.'**
  String get createAlreadyReceived;

  /// No description provided for @createPlayNow.
  ///
  /// In en, this message translates to:
  /// **'Play now'**
  String get createPlayNow;

  /// No description provided for @createLater.
  ///
  /// In en, this message translates to:
  /// **'Later (saved in Received)'**
  String get createLater;

  /// No description provided for @createLevelGeneric.
  ///
  /// In en, this message translates to:
  /// **'Custom level'**
  String get createLevelGeneric;

  /// No description provided for @createLevelBy.
  ///
  /// In en, this message translates to:
  /// **'By {name}'**
  String createLevelBy(String name);

  /// No description provided for @createSolvedMessage.
  ///
  /// In en, this message translates to:
  /// **'Well done! You solved this custom level.'**
  String get createSolvedMessage;

  /// No description provided for @createBackToHub.
  ///
  /// In en, this message translates to:
  /// **'Back to Create'**
  String get createBackToHub;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'id',
    'it',
    'ja',
    'ko',
    'pt',
    'ru',
    'th',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
