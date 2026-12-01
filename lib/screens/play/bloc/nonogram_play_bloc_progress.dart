part of 'nonogram_play_bloc.dart';

/// Saving the game in progress and detecting the solve. A custom level
/// ([_PlayBlocBase.customLevel]) saves to its own store and never touches
/// the campaign progress.
mixin _ProgressHandlers on _PlayBlocBase {
  void _onCurrentProgressSaveRequested(
    CurrentProgressSaveRequested event,
    Emitter emit,
  ) async {
    _lastOffset = Offset(event.offsetX, event.offsetY);
    final snapshot = NonogramSnapshotMapper.fromState(
      event.sourceState,
      viewportOffsetX: event.offsetX,
      viewportOffsetY: event.offsetY,
      elapsedMs: clock.elapsed.inMilliseconds,
    );
    if (snapshot != null) await _saveProgress(snapshot);
  }

  void _onSolveCheckRequested(SolveCheckRequested event, Emitter emit) {
    if (state.isSolved || state.puzzle == null) return;

    if (_engine.isSolved(puzzle: state.puzzle!, gridData: state.gridData)) {
      add(const PuzzleSolved());
    }
  }

  Future<void> _onPuzzleSolved(PuzzleSolved event, Emitter emit) async {
    final puzzle = state.puzzle!;
    clock.finish();
    final completionMs = clock.elapsed.inMilliseconds;
    final custom = customLevel;
    if (custom != null) {
      await custom.markSolved(completionMs);
    } else {
      await _recordCampaignSolve(puzzle, completionMs);
    }

    final nextState = state.copyWith(isSolved: true);
    emit(NonogramPlayCompletedState.fromState(nextState));
    // Transition to final solved state
    emit(nextState);
  }

  /// Saves the best time of a campaign level and clears its game.
  Future<void> _recordCampaignSolve(
    NonogramPuzzle puzzle,
    int completionMs,
  ) async {
    final now = DateTime.now();
    final existing = await _repository.getCompletedProgress();
    final levelRecord = existing.cast<NonogramCompletedProgress?>().firstWhere(
      (e) => e?.level == puzzle.level,
      orElse: () => null,
    );
    final best = levelRecord?.bestCompletionMs;
    await _repository.saveCompletedProgress(
      NonogramCompletedProgress(
        puzzleId: puzzle.id,
        level: puzzle.level,
        bestCompletionMs: best == null || completionMs < best
            ? completionMs
            : best,
        completedAt: now,
        lastPlayedAt: now,
      ),
    );
    await _repository.clearCurrentProgress();
  }
}
