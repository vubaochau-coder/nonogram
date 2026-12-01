import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';
import 'package:nonogram/engine/custom_level/custom_level_difficulty.dart';

import 'custom_level_fixtures.dart';

void main() {
  test('matches the score of the bundled levels', () {
    // Same formula as tools/image_levels/ordering.mjs, which scored them.
    final pack = jsonDecode(
      File('assets/levels/pack_001.json').readAsStringSync(),
    );
    for (final json in (pack['puzzles'] as List).take(40)) {
      final rows = (json['solution'] as List).cast<String>();
      final pins = [
        for (final p in (json['pinned'] as List? ?? const []))
          (row: p[0] as int, col: p[1] as int),
      ];
      final bundled = CustomLevel(
        title: json['title'] as String,
        solution: grid(rows),
        pinned: pins.toSet(),
      );
      final score = CustomLevelDifficulty.score(bundled);
      expect(
        score,
        closeTo((json['difficultyScore'] as num).toDouble(), 0.006),
        reason: json['id'] as String,
      );
    }
  });

  test('labels follow the bundled score ranges', () {
    expect(CustomLevelDifficulty.label(0), 1);
    expect(CustomLevelDifficulty.label(0.39), 1);
    expect(CustomLevelDifficulty.label(0.40), 2);
    expect(CustomLevelDifficulty.label(0.62), 5);
    expect(CustomLevelDifficulty.label(0.95), 10);
  });

  test('a bigger version of a picture is not easier', () {
    final small = level(catRows);
    final big = level([for (final row in catRows) row * 3]);
    expect(
      CustomLevelDifficulty.score(big),
      greaterThan(CustomLevelDifficulty.score(small)),
    );
  });
}
