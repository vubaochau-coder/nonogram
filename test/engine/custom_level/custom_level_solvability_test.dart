import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/engine/custom_level/custom_level_crop.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';
import 'package:nonogram/engine/custom_level/custom_level_solvability.dart';
import 'package:nonogram/engine/nonogram_solver.dart';

import 'custom_level_fixtures.dart';

void main() {
  const solvability = CustomLevelSolvability();

  group('NonogramSolver.solveByLogic', () {
    test('solves a logic level completely', () {
      final cat = level(catRows);
      final result = const NonogramSolver().solveByLogic(
        rowClues: cat.rowClues,
        colClues: cat.colClues,
      );
      expect(result, cat.solution);
    });

    test('returns null on contradicting clues', () {
      expect(
        const NonogramSolver().solveByLogic(
          rowClues: [
            [2],
            [0],
          ],
          colClues: [
            [0],
            [0],
          ],
        ),
        isNull,
      );
    });
  });

  group('analyze', () {
    test('reports no undetermined cell on a logic level', () {
      expect(solvability.analyze(grid(catRows)).solvableByLogic, isTrue);
    });

    test('reports exactly the cells a player would guess', () {
      final report = solvability.analyze(grid(ambiguousRows));
      expect(report.solvableByLogic, isFalse);
      expect(report.undetermined, {
        (row: 4, col: 0),
        (row: 4, col: 2),
        (row: 5, col: 0),
        (row: 5, col: 2),
      });
    });
  });

  group('suggestPins', () {
    test('needs no pin on a logic level', () {
      expect(solvability.suggestPins(grid(catRows), maxPins: 3), isEmpty);
    });

    test('pins one filled cell of the ambiguous corner', () {
      final pins = solvability.suggestPins(grid(ambiguousRows), maxPins: 1)!;
      expect(pins, hasLength(1));
      final pin = pins.single;
      expect(grid(ambiguousRows)[pin.row][pin.col], 1);
      expect(
        solvability.analyze(grid(ambiguousRows), pinned: pins).solvableByLogic,
        isTrue,
      );
    });

    test('keeps existing pins and gives up past the limit', () {
      final kept = {(row: 0, col: 1)};
      final pins = solvability.suggestPins(
        grid(ambiguousRows),
        maxPins: 2,
        pinned: kept,
      );
      expect(pins, containsAll(kept));
      expect(solvability.suggestPins(grid(ambiguousRows), maxPins: 0), isNull);
    });

    test('pinned random pictures become logic levels', () {
      final random = Random(3);
      for (var t = 0; t < 30; t++) {
        final solution = [
          for (var r = 0; r < 12; r++)
            [for (var c = 0; c < 12; c++) random.nextInt(3) == 0 ? 0 : 1],
        ];
        final pins = solvability.suggestPins(
          solution,
          maxPins: CustomLevelRules.maxPins,
        );
        if (pins == null) continue;
        expect(
          solvability.analyze(solution, pinned: pins).solvableByLogic,
          isTrue,
        );
        expect(pins.every((p) => solution[p.row][p.col] == 1), isTrue);
      }
    });
  });

  group('cropToContent', () {
    test('crops an unbounded drawing to its bounding box', () {
      final cropped = cropToContent({
        (row: -3, col: 10),
        (row: -1, col: 12),
        (row: -2, col: 11),
      });
      expect(cropped.top, -3);
      expect(cropped.left, 10);
      expect(cropped.solution, grid(['100', '010', '001']));
    });

    test('an empty drawing gives an empty board', () {
      expect(cropToContent(const {}).solution, isEmpty);
    });
  });
}
