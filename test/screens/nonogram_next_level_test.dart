import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/models/nonogram_completed_progress.dart';
import 'package:nonogram/screens/play/bloc/nonogram_play_bloc.dart';
import 'package:nonogram/screens/play/bloc/nonogram_play_event.dart';
import 'package:nonogram/screens/play/bloc/nonogram_play_state.dart';

import '../mocks/fake_nonogram_repository.dart';

void main() {
  test('next level after the last level is the first unsolved one', () async {
    final repository = FakeNonogramRepository();
    await repository.saveCompletedProgress(
      NonogramCompletedProgress(
        puzzleId: 'p-1',
        level: 1,
        bestCompletionMs: 1000,
        completedAt: DateTime.now(),
        lastPlayedAt: DateTime.now(),
      ),
    );
    final bloc = NonogramPlayBloc(repository: repository, initialLevel: 10);
    addTearDown(bloc.close);

    bloc.add(const LevelLoadRequested());
    await bloc.stream.firstWhere((s) => s.puzzle != null);
    bloc.add(const PuzzleSolved());
    await bloc.stream.firstWhere((s) => s.isSolved);

    bloc.add(const NextLevelRequested());

    await expectLater(
      bloc.stream,
      emitsThrough(predicate<NonogramPlayState>((s) => s.puzzle?.level == 2)),
    );
  });
}
