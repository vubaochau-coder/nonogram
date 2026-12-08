import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:in_app_review/in_app_review.dart';

import 'rating_policy.dart';

/// Asks the store to show its own rating card.
abstract class ReviewRequester {
  Future<void> requestReview();
}

/// Google Play In-App Review: Play decides whether the card shows (it has a
/// quota) and never tells the app whether the player rated.
class PlayReviewRequester implements ReviewRequester {
  const PlayReviewRequester();

  @override
  Future<void> requestReview() async {
    try {
      final review = InAppReview.instance;
      if (await review.isAvailable()) await review.requestReview();
    } catch (e) {
      debugPrint('Request review: $e');
    }
  }
}

/// Lời mời đánh giá app: nhớ đã hỏi bao nhiêu lần, quyết định có hỏi không
/// (theo [RatingPolicy]) rồi nhờ Google Play hiện thẻ đánh giá trong app.
/// Không hỏi ý kiến người chơi trước (chính sách của Play cấm lọc đánh giá).
class AppRatingController {
  AppRatingController._(this._box, {required RatingState state})
    : _state = state,
      policy = const RatingPolicy(),
      reviewer = const PlayReviewRequester();

  /// Dùng chung box tuỳ chọn với `OnboardingPreferences`.
  static const _boxName = 'nonogram_preferences_v1';

  /// Đặt bởi hộp thoại chọn sao cũ (trước 1.2.0): đã trả lời thì không hỏi
  /// nữa.
  static const _answeredKey = 'rating_answered';
  static const _promptsKey = 'rating_prompts';
  static const _lastSolvedKey = 'rating_last_prompt_solved';

  final Box<dynamic>? _box;
  final RatingPolicy policy;
  final ReviewRequester reviewer;
  RatingState _state;

  RatingState get state => _state;

  /// Gọi sau `Hive.initFlutter()`.
  static Future<AppRatingController> load() async {
    try {
      final box = await Hive.openBox<dynamic>(_boxName);
      return AppRatingController._(
        box,
        state: RatingState(
          answered: box.get(_answeredKey) == true,
          prompts: (box.get(_promptsKey) as int?) ?? 0,
          lastPromptSolved: box.get(_lastSolvedKey) as int?,
        ),
      );
    } catch (_) {
      return AppRatingController._(null, state: const RatingState());
    }
  }

  /// Dùng trong test: không lưu.
  AppRatingController.inMemory({
    RatingState state = const RatingState(),
    this.policy = const RatingPolicy(),
    required this.reviewer,
  }) : _box = null,
       _state = state;

  bool shouldPrompt(int solvedLevels) =>
      policy.shouldPrompt(solvedLevels: solvedLevels, state: _state);

  /// Hỏi đánh giá nếu đến lúc. Trả về true nếu đã nhờ Play hiện thẻ (Play
  /// có thể không hiện), để lần này không hiện thêm quảng cáo xen kẽ.
  Future<bool> maybeRequest(int solvedLevels) async {
    if (!shouldPrompt(solvedLevels)) return false;
    _state = RatingState(
      answered: _state.answered,
      prompts: _state.prompts + 1,
      lastPromptSolved: solvedLevels,
    );
    await _box?.put(_promptsKey, _state.prompts);
    await _box?.put(_lastSolvedKey, solvedLevels);
    await reviewer.requestReview();
    return true;
  }

  /// Công cụ tester: quên mọi lần đã hỏi, như người chơi mới.
  Future<void> debugReset() async {
    _state = const RatingState();
    await _box?.delete(_answeredKey);
    await _box?.delete(_promptsKey);
    await _box?.delete(_lastSolvedKey);
  }

  /// Công cụ tester: nhờ Play hiện thẻ ngay, không theo [policy].
  Future<void> debugRequest() => reviewer.requestReview();
}
