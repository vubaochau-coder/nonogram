import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/screens/create/editor/level_editor_controller.dart';

void main() {
  late LevelEditorController controller;

  setUp(() => controller = LevelEditorController());
  tearDown(() => controller.dispose());

  void stroke(List<({int row, int col})> cells) {
    controller.beginStroke(cells.first);
    for (var i = 1; i < cells.length; i++) {
      controller.extendStroke(cells[i - 1], cells[i]);
    }
    controller.endStroke();
  }

  test('draws anywhere, negative cells included, and tracks bounds', () {
    stroke([(row: -5, col: 100)]);
    stroke([(row: 3, col: 98)]);
    expect(controller.filled, hasLength(2));
    expect(controller.bounds, (top: -5, left: 98, bottom: 3, right: 100));
    expect(controller.isDirty, isTrue);
  });

  test('a fast drag fills the cells in between', () {
    stroke([(row: 0, col: 0), (row: 0, col: 4)]);
    expect(controller.filled, hasLength(5));
    stroke([(row: 1, col: 0), (row: 4, col: 3)]);
    expect(controller.filled, contains((row: 4, col: 3)));
    expect(controller.filled, hasLength(9));
  });

  test('erasing shrinks the bounds', () {
    stroke([(row: 0, col: 0), (row: 0, col: 9)]);
    stroke([(row: 0, col: 9), (row: 0, col: 5)]);
    expect(controller.bounds, (top: 0, left: 0, bottom: 0, right: 4));
    stroke([(row: 0, col: 0), (row: 0, col: 4)]);
    expect(controller.bounds, isNull);
    expect(controller.isEmpty, isTrue);
  });

  test('with the pen, tapping a filled cell clears it', () {
    stroke([(row: 0, col: 0), (row: 0, col: 3)]);
    stroke([(row: 0, col: 2)]);
    expect(controller.filled, {
      (row: 0, col: 0),
      (row: 0, col: 1),
      (row: 0, col: 3),
    });
    controller.undo();
    expect(controller.filled, hasLength(4));
  });

  test('a pen drag starting on a filled cell erases, even over empty '
      'cells', () {
    stroke([(row: 0, col: 0), (row: 0, col: 2)]);
    stroke([(row: 0, col: 1), (row: 0, col: 5)]);
    expect(controller.filled, {(row: 0, col: 0)});
  });

  test('the move tool never draws', () {
    controller.tool = EditorTool.move;
    stroke([(row: 0, col: 0), (row: 0, col: 3)]);
    expect(controller.isEmpty, isTrue);
  });

  test('undo and redo work stroke by stroke', () {
    stroke([(row: 0, col: 0), (row: 0, col: 2)]);
    stroke([(row: 0, col: 1)]);
    expect(controller.filled, hasLength(2));

    controller.undo();
    expect(controller.filled, hasLength(3));
    controller.undo();
    expect(controller.isEmpty, isTrue);
    expect(controller.canUndo, isFalse);

    controller.redo();
    controller.redo();
    expect(controller.filled, {(row: 0, col: 0), (row: 0, col: 2)});
    expect(controller.canRedo, isFalse);
  });

  test('a new stroke clears redo', () {
    stroke([(row: 0, col: 0)]);
    controller.undo();
    stroke([(row: 1, col: 1)]);
    expect(controller.canRedo, isFalse);
  });

  test('toLevel crops the drawing and moves pins with it', () {
    stroke([(row: 10, col: 20), (row: 10, col: 22)]);
    stroke([(row: 12, col: 20)]);
    controller.setPins([(row: 12, col: 20), (row: 0, col: 0)]);
    final level = controller.toLevel(title: 'T', author: 'A');
    expect(level.solution, [
      [1, 1, 1],
      [0, 0, 0],
      [1, 0, 0],
    ]);
    // The pin outside the drawing is dropped.
    expect(level.pinned, {(row: 2, col: 0)});
    expect(controller.toCanvas((row: 2, col: 0)), (row: 12, col: 20));
  });

  test('erasing a pinned cell removes the pin, undo brings it back', () {
    stroke([(row: 0, col: 0), (row: 0, col: 1)]);
    controller.setPins([(row: 0, col: 1)]);
    stroke([(row: 0, col: 1)]);
    expect(controller.pinned, isEmpty);
    controller.undo();
    expect(controller.pinned, {(row: 0, col: 1)});
  });

  test('clearAll clears everything as one undoable step', () {
    stroke([(row: 0, col: 0), (row: 0, col: 3)]);
    stroke([(row: 2, col: 0), (row: 2, col: 2)]);
    controller.setPins([(row: 2, col: 1)]);
    controller.clearAll();
    expect(controller.isEmpty, isTrue);
    expect(controller.bounds, isNull);
    expect(controller.pinned, isEmpty);

    controller.undo();
    expect(controller.filled, hasLength(7));
    expect(controller.pinned, {(row: 2, col: 1)});
    controller.redo();
    expect(controller.isEmpty, isTrue);
  });

  test('clearAll on an empty drawing records nothing', () {
    controller.clearAll();
    expect(controller.canUndo, isFalse);
    expect(controller.isDirty, isFalse);
  });

  test('starts from a saved level, unchanged until edited', () {
    final loaded = LevelEditorController(
      filled: [(row: 0, col: 0), (row: 1, col: 1)],
      pinned: [(row: 1, col: 1)],
    );
    addTearDown(loaded.dispose);
    expect(loaded.isDirty, isFalse);
    expect(loaded.pinned, {(row: 1, col: 1)});
    expect(loaded.canUndo, isFalse);
  });
}
