import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/data/custom_levels/custom_level_receive_result.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:nonogram/data/custom_levels/custom_level_store.dart';
import 'package:nonogram/engine/custom_level/codec/custom_level_codec.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:nonogram/models/nonogram_board_snapshot.dart';
import 'package:nonogram/models/nonogram_interaction_mode.dart';

import '../../engine/custom_level/custom_level_fixtures.dart';

void main() {
  late DateTime now;
  late CustomLevelRepository repo;

  setUp(() {
    now = DateTime(2026, 12, 1, 9);
    repo = CustomLevelRepository(
      CustomLevelStore.inMemory(),
      now: () => now,
      random: Random(1),
    );
    addTearDown(repo.dispose);
  });

  void later() => now = now.add(const Duration(minutes: 1));

  NonogramBoardSnapshot snapshot(String id) => NonogramBoardSnapshot(
    puzzleId: id,
    level: 0,
    gridData: const [],
    startTime: now,
    interactionMode: NonogramInteractionMode.fill,
  );

  group('own levels', () {
    test('a draft is saved unchecked and can be edited in place', () async {
      final draft = await repo.saveDraft(level(ambiguousRows, title: 'Cá'));
      expect(draft.id, startsWith('m-'));
      expect(draft.status, CustomLevelStatus.draft);

      later();
      final edited = await repo.saveDraft(
        level(catRows, title: 'Mèo'),
        id: draft.id,
      );
      expect(edited.id, draft.id);
      expect(edited.createdAt, draft.createdAt);
      expect(edited.updatedAt, now);
      expect(repo.mine.single.level.title, 'Mèo');
    });

    test('a checked level can be shared, a draft cannot', () async {
      final checked = await repo.saveChecked(level(catRows, title: 'Mèo'));
      expect(checked.status, CustomLevelStatus.checked);
      final code = repo.shareCode(checked);
      expect(CustomLevelCodec.decode(code).title, 'Mèo');

      final draft = await repo.saveDraft(level(catRows));
      expect(() => repo.shareCode(draft), throwsArgumentError);
    });

    test('saveChecked refuses a level breaking the structure rules', () {
      expect(
        () => repo.saveChecked(level(catRows, title: '')),
        throwsArgumentError,
      );
    });

    test('editing drops the test game on the old picture', () async {
      final entry = await repo.saveChecked(level(catRows));
      await repo.saveProgress(entry.id, snapshot(entry.id));
      await repo.saveDraft(level(catRows, title: 'New'), id: entry.id);
      expect(repo.progress(entry.id), isNull);
    });

    test('newest edit comes first', () async {
      final a = await repo.saveDraft(level(catRows, title: 'A'));
      later();
      await repo.saveDraft(level(catRows, title: 'B'));
      later();
      await repo.saveDraft(level(catRows, title: 'A2'), id: a.id);
      expect(repo.mine.map((e) => e.level.title), ['A2', 'B']);
    });
  });

  group('receiving', () {
    String codeOf(String title) =>
        CustomLevelCodec.encode(level(catRows, title: title, author: 'An'));

    test('adds a new level once', () async {
      final first = await repo.receive(codeOf('Mèo của An'));
      expect(first, isA<CustomLevelReceived>());
      final entry = (first as CustomLevelReceived).entry;
      expect(entry.id, startsWith('r-'));
      expect(entry.status, CustomLevelStatus.unplayed);

      final again = await repo.receive(codeOf('Mèo của An').toLowerCase());
      expect(again, isA<CustomLevelAlreadyReceived>());
      expect(repo.received, hasLength(1));
    });

    test('recognizes the player\'s own level', () async {
      final own = await repo.saveChecked(level(catRows, title: 'Mèo'));
      final result = await repo.receive(repo.shareCode(own));
      expect(result, isA<CustomLevelIsOwn>());
      expect(repo.received, isEmpty);
    });

    test('reports unreadable codes', () async {
      final result = await repo.receive('https://example.com');
      expect(
        (result as CustomLevelUnreadable).error,
        CustomLevelFormatError.notALevelCode,
      );
    });

    test('rejects levels that break the rules', () async {
      final code = CustomLevelCodec.encode(level(ambiguousRows));
      final result = await repo.receive(code);
      expect((result as CustomLevelInvalid).issues, [
        CustomLevelIssue.notSolvableByLogic,
      ]);
      expect(repo.received, isEmpty);
    });

    test('tracks play: started, solved, best time', () async {
      final id =
          ((await repo.receive(codeOf('X'))) as CustomLevelReceived).entry.id;
      await repo.saveProgress(id, snapshot(id));
      expect(repo.byId(id)!.status, CustomLevelStatus.playing);
      expect(repo.progress(id), isNotNull);

      await repo.markSolved(id, elapsedMs: 9000);
      expect(repo.byId(id)!.status, CustomLevelStatus.solved);
      expect(repo.progress(id), isNull);
      await repo.markSolved(id, elapsedMs: 12000);
      expect(repo.byId(id)!.bestMs, 9000);
      await repo.markSolved(id, elapsedMs: 7000);
      expect(repo.byId(id)!.bestMs, 7000);
    });

    test('unsolved levels are listed before solved ones', () async {
      final a =
          ((await repo.receive(codeOf('A'))) as CustomLevelReceived).entry;
      later();
      await repo.receive(codeOf('B'));
      later();
      await repo.receive(codeOf('C'));
      await repo.markSolved(a.id, elapsedMs: 1);
      later();
      await repo.markSolved(
        repo.received.firstWhere((e) => e.level.title == 'C').id,
        elapsedMs: 1,
      );
      expect(repo.received.map((e) => e.level.title), ['B', 'C', 'A']);
    });
  });

  test('delete removes the level and its game, and notifies', () async {
    final entry = await repo.saveChecked(level(catRows));
    await repo.saveProgress(entry.id, snapshot(entry.id));
    var notified = 0;
    repo.changes.listen((_) => notified++);
    await repo.delete(entry.id);
    expect(repo.mine, isEmpty);
    expect(repo.progress(entry.id), isNull);
    expect(notified, 1);
  });

  test('remembers the creator name, trimmed', () async {
    expect(repo.authorName, '');
    await repo.saveAuthorName('  Bảo ');
    expect(repo.authorName, 'Bảo');
  });
}
