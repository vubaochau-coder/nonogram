import 'package:flutter/material.dart';
import 'package:nonogram/data/custom_levels/custom_level_play.dart';
import 'package:nonogram/screens/create/create_hub_screen.dart';
import 'package:nonogram/screens/create/editor/level_editor_screen.dart';
import 'package:nonogram/screens/create/receive/received_level_screen.dart';
import 'package:nonogram/screens/create/receive/scan_level_screen.dart';
import 'package:nonogram/screens/create/share/share_level_screen.dart';
import 'package:nonogram/screens/dashboard/nonogram_dashboard_screen.dart';
import 'package:nonogram/screens/finale/nonogram_finale_screen.dart';
import 'package:nonogram/screens/guide/nonogram_guide_screen.dart';
import 'package:nonogram/screens/history/nonogram_history_detail_screen.dart';
import 'package:nonogram/screens/history/nonogram_history_screen.dart';
import 'package:nonogram/screens/play/nonogram_play_screen.dart';
import 'package:nonogram/screens/tutorial/nonogram_tutorial_screen.dart';

/// Các màn hình của app. Giữ cùng tên với bản trong Nexora để code UI
/// chuyển sang không phải sửa, nhưng điều hướng chỉ là Navigator thường.
sealed class AppRouteIntent<T> {
  const AppRouteIntent();

  Widget build();

  Route<T> route() => MaterialPageRoute<T>(builder: (_) => build());
}

class NonogramIntent extends AppRouteIntent<void> {
  const NonogramIntent();

  @override
  Widget build() => const NonogramDashboardScreen();
}

class NonogramPlayIntent extends AppRouteIntent<void> {
  final int initialLevel;
  const NonogramPlayIntent({this.initialLevel = 1});

  @override
  Widget build() => NonogramPlayScreen(initialLevel: initialLevel);
}

class NonogramCompletedResultsIntent extends AppRouteIntent<void> {
  const NonogramCompletedResultsIntent();

  @override
  Widget build() => const NonogramHistoryScreen();
}

class NonogramCompletedResultDetailIntent extends AppRouteIntent<void> {
  final int level;
  const NonogramCompletedResultDetailIntent({required this.level});

  @override
  Widget build() => NonogramHistoryDetailScreen(level: level);
}

/// Congratulations shown after the player has solved every level.
class NonogramFinaleIntent extends AppRouteIntent<void> {
  const NonogramFinaleIntent();

  @override
  Widget build() => const NonogramFinaleScreen();
}

class NonogramGuideIntent extends AppRouteIntent<void> {
  const NonogramGuideIntent();

  @override
  Widget build() => const NonogramGuideScreen();
}

/// Bài hướng dẫn tương tác. Kết quả `true`: người chơi muốn xem tiếp các kỹ
/// thuật giải.
class NonogramTutorialIntent extends AppRouteIntent<bool> {
  const NonogramTutorialIntent();

  @override
  Widget build() => const NonogramTutorialScreen();
}

/// "Sáng tạo": the player's own and received custom levels.
class CreateHubIntent extends AppRouteIntent<void> {
  const CreateHubIntent();

  @override
  Widget build() => const CreateHubScreen();
}

/// Level editor; [entryId] edits an own level, null draws a new one.
class LevelEditorIntent extends AppRouteIntent<void> {
  const LevelEditorIntent({this.entryId});

  final String? entryId;

  @override
  Widget build() => LevelEditorScreen(entryId: entryId);
}

class ShareLevelIntent extends AppRouteIntent<void> {
  const ShareLevelIntent({required this.entryId, this.justSaved = false});

  final String entryId;
  final bool justSaved;

  @override
  Widget build() => ShareLevelScreen(entryId: entryId, justSaved: justSaved);
}

class ScanLevelIntent extends AppRouteIntent<void> {
  const ScanLevelIntent();

  @override
  Widget build() => const ScanLevelScreen();
}

/// Preview of a received level, right after scanning it.
class ReceivedLevelIntent extends AppRouteIntent<void> {
  const ReceivedLevelIntent({required this.entryId, this.alreadyHad = false});

  final String entryId;
  final bool alreadyHad;

  @override
  Widget build() =>
      ReceivedLevelScreen(entryId: entryId, alreadyHad: alreadyHad);
}

/// Plays a custom level (own, received, or a test of the editor drawing).
class CustomPlayIntent extends AppRouteIntent<void> {
  const CustomPlayIntent({required this.customLevel});

  final CustomLevelPlay customLevel;

  @override
  Widget build() =>
      NonogramPlayScreen(initialLevel: 0, customLevel: customLevel);
}

extension AppRouteNavigation on BuildContext {
  Future<T?> navigate<T>(AppRouteIntent<T> intent) {
    return Navigator.of(this).push<T>(intent.route());
  }
}
