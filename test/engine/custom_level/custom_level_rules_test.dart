import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';

import 'custom_level_fixtures.dart';

void main() {
  List<CustomLevelIssue> issues(CustomLevel level) =>
      CustomLevelRules.allIssues(level);

  CustomLevel sized(int rows, int cols) => CustomLevel(
    title: 'Block',
    solution: List.generate(rows, (_) => List.filled(cols, 1)),
  );

  test('a valid level has no issues', () {
    expect(issues(level(catRows)), isEmpty);
  });

  test('size must stay within 5 and 50 on both sides', () {
    expect(issues(sized(5, 5)), isEmpty);
    expect(issues(sized(50, 50)), isEmpty);
    expect(issues(sized(4, 10)), [CustomLevelIssue.tooSmall]);
    expect(issues(sized(10, 51)), [CustomLevelIssue.tooLarge]);
    expect(issues(CustomLevel(title: 'Empty', solution: const [])), [
      CustomLevelIssue.tooSmall,
    ]);
  });

  test('rejects malformed solutions', () {
    final jagged = CustomLevel(
      title: 'Jagged',
      solution: [
        ...List.generate(4, (_) => List.filled(5, 1)),
        [1, 1, 1],
      ],
      pinned: {(row: 4, col: 4)},
    );
    expect(issues(jagged), [CustomLevelIssue.malformedSolution]);
    final notBinary = CustomLevel(
      title: 'Two',
      solution: List.generate(5, (_) => List.filled(5, 2)),
    );
    expect(issues(notBinary), [CustomLevelIssue.malformedSolution]);
  });

  group('names', () {
    test('title is required', () {
      expect(issues(level(catRows, title: '   ')), [
        CustomLevelIssue.missingTitle,
      ]);
    });

    test('title and author are counted in characters', () {
      final title24 = 'ệ' * CustomLevelRules.maxTitleChars;
      final author16 = 'ữ' * CustomLevelRules.maxAuthorChars;
      expect(issues(level(catRows, title: title24, author: author16)), isEmpty);
      expect(issues(level(catRows, title: '${title24}a')), [
        CustomLevelIssue.titleTooLong,
      ]);
      expect(issues(level(catRows, author: '${author16}a')), [
        CustomLevelIssue.authorTooLong,
      ]);
    });

    test('characters over three bytes also hit the byte cap', () {
      // 20 emoji: under 24 characters but 80 bytes.
      expect(issues(level(catRows, title: '🐱' * 20)), [
        CustomLevelIssue.titleTooLong,
      ]);
    });

    test('control characters are rejected', () {
      expect(issues(level(catRows, title: 'Cat\nDog')), [
        CustomLevelIssue.invalidCharacters,
      ]);
    });
  });

  group('pins', () {
    test('limit is 5% of the cells, at most 20', () {
      expect(CustomLevelRules.maxPinsFor(5, 5), 1);
      expect(CustomLevelRules.maxPinsFor(12, 7), 4);
      expect(CustomLevelRules.maxPinsFor(50, 50), 20);
    });

    test('too many pins', () {
      final pins = {for (var c = 1; c < 9; c++) (row: 2, col: c)};
      expect(issues(level(catRows, pinned: pins)), [
        CustomLevelIssue.tooManyPins,
      ]);
    });

    test('pins must be filled cells on the board', () {
      expect(issues(level(catRows, pinned: {(row: 0, col: 0)})), [
        CustomLevelIssue.invalidPin,
      ]);
      expect(issues(level(catRows, pinned: {(row: 8, col: 1)})), [
        CustomLevelIssue.invalidPin,
      ]);
    });
  });

  group('logic solvability', () {
    test('a level that needs guessing is reported', () {
      expect(issues(level(ambiguousRows)), [
        CustomLevelIssue.notSolvableByLogic,
      ]);
    });

    test('a pin can make it solvable', () {
      expect(issues(level(ambiguousRows, pinned: {(row: 4, col: 2)})), isEmpty);
    });

    test('is skipped while the structure is invalid', () {
      expect(issues(level(ambiguousRows, title: '')), [
        CustomLevelIssue.missingTitle,
      ]);
    });
  });
}
