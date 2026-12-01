import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nonogram/data/custom_levels/custom_level_store.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:nonogram/models/nonogram_board_snapshot.dart';
import 'package:nonogram/models/nonogram_interaction_mode.dart';

import '../../engine/custom_level/custom_level_fixtures.dart';

void main() {
  late Directory dir;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('custom_levels');
    Hive.init(dir.path);
  });

  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  final created = DateTime(2026, 12, 1, 9);
  final entry = CustomLevelEntry(
    id: 'm-1',
    origin: CustomLevelOrigin.mine,
    level: level(
      catRows,
      title: 'Mèo nhà mình',
      author: 'Bảo',
      pinned: {(row: 2, col: 1)},
    ),
    checked: true,
    createdAt: created,
    updatedAt: created,
    bestMs: 4200,
    solvedAt: created,
  );

  test('keeps levels, games and the author across reopening', () async {
    final store = await CustomLevelStore.load();
    await store.putEntry(entry);
    await store.putProgress(
      'm-1',
      NonogramBoardSnapshot(
        puzzleId: 'm-1',
        level: 0,
        gridData: const [],
        startTime: created,
        interactionMode: NonogramInteractionMode.fill,
        elapsedMs: 1500,
      ),
    );
    await store.putAuthor('Bảo');
    await Hive.close();

    final reopened = await CustomLevelStore.load();
    final saved = reopened.entry('m-1')!;
    expect(saved.level.title, 'Mèo nhà mình');
    expect(saved.level.author, 'Bảo');
    expect(saved.level.solution, entry.level.solution);
    expect(saved.level.pinned, {(row: 2, col: 1)});
    expect(saved.status, CustomLevelStatus.checked);
    expect(saved.bestMs, 4200);
    expect(saved.solvedAt, created);
    expect(reopened.progress('m-1')!.elapsedMs, 1500);
    expect(reopened.author, 'Bảo');
  });

  test('skips unreadable records instead of failing', () async {
    final box = await Hive.openBox<dynamic>(CustomLevelStore.boxName);
    await box.put('level:broken', {'id': 'broken'});
    await box.put('progress:broken', 'not a map');
    await Hive.close();

    final store = await CustomLevelStore.load();
    expect(store.entries, isEmpty);
    expect(store.progress('broken'), isNull);
  });

  test('deleting removes the game too', () async {
    final store = await CustomLevelStore.load();
    await store.putEntry(entry);
    await store.deleteEntry('m-1');
    await Hive.close();
    expect((await CustomLevelStore.load()).entry('m-1'), isNull);
  });
}
