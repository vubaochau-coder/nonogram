import 'package:nonogram/engine/custom_level/custom_level_difficulty.dart';
import 'package:nonogram/engine/model/nonogram_puzzle.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:nonogram/models/nonogram_board_snapshot.dart';

import 'custom_level_repository.dart';

/// A custom level opened on the play screen.
///
/// The play screen saves its game and records the solve here instead of in
/// the campaign progress, so custom levels never count as solved campaign
/// levels and never earn anything.
class CustomLevelPlay {
  CustomLevelPlay(this.repository, CustomLevelEntry entry)
    : entryId = entry.id,
      puzzle = puzzleOf(entry);

  final CustomLevelRepository repository;
  final String entryId;
  final NonogramPuzzle puzzle;

  NonogramBoardSnapshot? get progress => repository.progress(entryId);

  Future<void> saveProgress(NonogramBoardSnapshot snapshot) =>
      repository.saveProgress(entryId, snapshot);

  Future<void> markSolved(int elapsedMs) =>
      repository.markSolved(entryId, elapsedMs: elapsedMs);

  /// The playable puzzle of [entry]. Its level number is 0: custom levels
  /// are not part of the campaign.
  static NonogramPuzzle puzzleOf(CustomLevelEntry entry) {
    final level = entry.level;
    final score = CustomLevelDifficulty.score(level);
    return NonogramPuzzle(
      id: entry.id,
      title: level.title,
      author: level.author,
      difficulty: '${CustomLevelDifficulty.label(score)}/10',
      difficultyScore: score,
      level: 0,
      solution: level.solution,
      pinnedCells: level.pinned,
    );
  }
}
