import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';
import 'package:nonogram/screens/create/editor/level_editor_check.dart';

import '../../engine/custom_level/custom_level_fixtures.dart';

void main() {
  test('a logic level passes', () {
    expect(checkLevelSync(level(catRows)).passes, isTrue);
  });

  test('a level needing guesses gets the cells and pins to fix it', () {
    final result = checkLevelSync(level(ambiguousRows));
    expect(result.passes, isFalse);
    expect(result.issues, isEmpty);
    expect(result.undetermined, hasLength(4));
    expect(result.suggestedPins, hasLength(1));
  });

  test('structure problems are reported before solving', () {
    final result = checkLevelSync(level(['11111', '11111']));
    expect(result.issues, [CustomLevelIssue.tooSmall]);
    expect(result.undetermined, isEmpty);
  });
}
