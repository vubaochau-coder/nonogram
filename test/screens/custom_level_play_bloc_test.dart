import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/data/custom_levels/custom_level_play.dart';
import 'package:nonogram/data/custom_levels/custom_level_receive_result.dart';
import 'package:nonogram/data/custom_levels/custom_level_repository.dart';
import 'package:nonogram/data/custom_levels/custom_level_store.dart';
import 'package:nonogram/engine/custom_level/codec/custom_level_codec.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:nonogram/screens/play/bloc/nonogram_play_bloc.dart';
import 'package:nonogram/screens/play/bloc/nonogram_play_event.dart';

import '../engine/custom_level/custom_level_fixtures.dart';
import '../mocks/fake_nonogram_repository.dart';

void main() {
  late FakeNonogramRepository campaign;
  late CustomLevelRepository customLevels;
  late CustomLevelEntry entry;

  setUp(() async {
    campaign = FakeNonogramRepository();
    customLevels = CustomLevelRepository(CustomLevelStore.inMemory());
    final code = CustomLevelCodec.encode(
      level(catRows, title: 'Mèo', author: 'An'),
    );
    entry = ((await customLevels.receive(code)) as CustomLevelReceived).entry;
  });

  NonogramPlayBloc open() {
    final bloc = NonogramPlayBloc(
      repository: campaign,
      initialLevel: 0,
      customLevel: CustomLevelPlay(customLevels, entry),
    )..add(const InitialRequested());
    addTearDown(bloc.close);
    return bloc;
  }

  test('plays the custom puzzle with its own id and no level number', () async {
    final bloc = open();
    final state = await bloc.stream.firstWhere(
      (s) => s.puzzle != null && !s.isLoading,
    );
    expect(state.puzzle!.id, entry.id);
    expect(state.puzzle!.level, 0);
    expect(state.puzzle!.title, 'Mèo');
    expect(state.puzzle!.difficulty, endsWith('/10'));
  });

  test('saves the game to the custom store, not the campaign', () async {
    final bloc = open();
    await bloc.stream.firstWhere((s) => s.puzzle != null && !s.isLoading);
    bloc.add(const CellTapped(0, 1, offsetX: 0, offsetY: 0));
    await bloc.stream.first;
    await bloc.close();

    expect(customLevels.progress(entry.id), isNotNull);
    expect(customLevels.byId(entry.id)!.status, CustomLevelStatus.playing);
    expect(await campaign.getCurrentProgress(), isNull);
  });

  test('a solve is recorded on the custom level only', () async {
    final bloc = open();
    await bloc.stream.firstWhere((s) => s.puzzle != null && !s.isLoading);
    bloc.add(const DebugSolveRequested());
    await bloc.stream.firstWhere((s) => s.isSolved);
    await Future<void>.delayed(Duration.zero);

    final saved = customLevels.byId(entry.id)!;
    expect(saved.status, CustomLevelStatus.solved);
    expect(saved.bestMs, isNotNull);
    expect(await campaign.getCompletedProgress(), isEmpty);
  });

  test('reopening resumes the saved game', () async {
    final first = open();
    await first.stream.firstWhere((s) => s.puzzle != null && !s.isLoading);
    first.add(const CellTapped(0, 1, offsetX: 0, offsetY: 0));
    await first.stream.first;
    await first.close();

    final second = open();
    final state = await second.stream.firstWhere(
      (s) => s.puzzle != null && !s.isLoading,
    );
    expect(state.gridData[0][1].name, 'filled');
  });
}
