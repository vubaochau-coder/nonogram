/// Khi nào hỏi người chơi đánh giá app:
///
/// - lần đầu sau khi đã giải [firstAfter] màn;
/// - hỏi lại sau mỗi [repeatEvery] màn nữa, tối đa [maxPrompts] lần (app
///   không biết người chơi có đánh giá không: Google Play không báo, và tự
///   giới hạn số lần hiện thẻ đánh giá);
/// - đã trả lời hộp thoại chọn sao của bản cũ thì không hỏi nữa.
class RatingPolicy {
  const RatingPolicy({
    this.firstAfter = 5,
    this.repeatEvery = 15,
    this.maxPrompts = 3,
  });

  final int firstAfter;
  final int repeatEvery;
  final int maxPrompts;

  bool shouldPrompt({required int solvedLevels, required RatingState state}) {
    if (state.answered || state.prompts >= maxPrompts) return false;
    if (solvedLevels < firstAfter) return false;
    final last = state.lastPromptSolved;
    return last == null || solvedLevels - last >= repeatEvery;
  }
}

/// Trạng thái đã lưu của lời mời đánh giá.
class RatingState {
  const RatingState({
    this.answered = false,
    this.prompts = 0,
    this.lastPromptSolved,
  });

  /// Người chơi đã chọn số sao ở hộp thoại của bản cũ (trước 1.2.0).
  final bool answered;

  /// Số lần đã hiện lời mời.
  final int prompts;

  /// Số màn đã giải ở lần hiện gần nhất.
  final int? lastPromptSolved;
}
