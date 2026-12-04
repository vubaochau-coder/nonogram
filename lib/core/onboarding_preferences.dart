import 'package:hive_flutter/hive_flutter.dart';

/// Ghi nhớ các hướng dẫn đã hiện cho người chơi: bài "Cách chơi" lần đầu mở
/// app, hướng dẫn thao tác trong màn chơi, mẹo di chuyển trên màn lớn và mẹo
/// kéo để tô nhiều ô, hướng dẫn các công cụ của màn vẽ (Sáng tạo).
/// Dùng chung box tuỳ chọn với `AppThemeModeController`.
class OnboardingPreferences {
  OnboardingPreferences._(
    this._box, {
    required bool tutorialSeen,
    required bool playCoachSeen,
    required bool scrollTipSeen,
    required bool dragTipSeen,
    required bool editorGuideSeen,
  }) : _tutorialSeen = tutorialSeen,
       _playCoachSeen = playCoachSeen,
       _scrollTipSeen = scrollTipSeen,
       _dragTipSeen = dragTipSeen,
       _editorGuideSeen = editorGuideSeen;

  static const _boxName = 'nonogram_preferences_v1';
  static const _tutorialSeenKey = 'tutorial_seen';
  static const _playCoachSeenKey = 'play_coach_seen';
  static const _scrollTipSeenKey = 'scroll_tip_seen';
  static const _dragTipSeenKey = 'drag_tip_seen';
  static const _editorGuideSeenKey = 'editor_guide_seen';

  final Box<dynamic>? _box;
  bool _tutorialSeen;
  bool _playCoachSeen;
  bool _scrollTipSeen;
  bool _dragTipSeen;
  bool _editorGuideSeen;

  /// Gọi sau `Hive.initFlutter()`.
  static Future<OnboardingPreferences> load() async {
    try {
      final box = await Hive.openBox<dynamic>(_boxName);
      return OnboardingPreferences._(
        box,
        tutorialSeen: box.get(_tutorialSeenKey) == true,
        playCoachSeen: box.get(_playCoachSeenKey) == true,
        scrollTipSeen: box.get(_scrollTipSeenKey) == true,
        dragTipSeen: box.get(_dragTipSeenKey) == true,
        editorGuideSeen: box.get(_editorGuideSeenKey) == true,
      );
    } catch (_) {
      return OnboardingPreferences._(
        null,
        tutorialSeen: false,
        playCoachSeen: false,
        scrollTipSeen: false,
        dragTipSeen: false,
        editorGuideSeen: false,
      );
    }
  }

  /// Dùng trong test: không lưu.
  OnboardingPreferences.inMemory({
    bool tutorialSeen = false,
    bool playCoachSeen = false,
    bool scrollTipSeen = false,
    bool dragTipSeen = false,
    bool editorGuideSeen = false,
  }) : _box = null,
       _tutorialSeen = tutorialSeen,
       _playCoachSeen = playCoachSeen,
       _scrollTipSeen = scrollTipSeen,
       _dragTipSeen = dragTipSeen,
       _editorGuideSeen = editorGuideSeen;

  bool get tutorialSeen => _tutorialSeen;

  /// Đã xem hướng dẫn các nút / cử chỉ trong màn chơi.
  bool get playCoachSeen => _playCoachSeen;

  /// Đã xem mẹo kéo bàn chơi trên màn lớn.
  bool get scrollTipSeen => _scrollTipSeen;

  /// Đã biết kéo ngón tay để tô nhiều ô (đã kéo, học xong phần thao tác của
  /// "Cách chơi", hoặc đã bấm "Đã hiểu" ở mẹo kéo).
  bool get dragTipSeen => _dragTipSeen;

  /// Has seen the tour of the level editor's tools (it opens by itself the
  /// first time the editor opens; the "?" button shows it again).
  bool get editorGuideSeen => _editorGuideSeen;

  Future<void> markTutorialSeen() async {
    if (_tutorialSeen) return;
    _tutorialSeen = true;
    await _box?.put(_tutorialSeenKey, true);
  }

  Future<void> markPlayCoachSeen() async {
    if (_playCoachSeen) return;
    _playCoachSeen = true;
    await _box?.put(_playCoachSeenKey, true);
  }

  Future<void> markDragTipSeen() async {
    if (_dragTipSeen) return;
    _dragTipSeen = true;
    await _box?.put(_dragTipSeenKey, true);
  }

  Future<void> markScrollTipSeen() async {
    if (_scrollTipSeen) return;
    _scrollTipSeen = true;
    await _box?.put(_scrollTipSeenKey, true);
  }

  Future<void> markEditorGuideSeen() async {
    if (_editorGuideSeen) return;
    _editorGuideSeen = true;
    await _box?.put(_editorGuideSeenKey, true);
  }
}
