import 'package:hive_flutter/hive_flutter.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:nonogram/models/nonogram_board_snapshot.dart';

/// Saves custom levels, their unfinished games and the creator name.
///
/// A Hive box of its own, apart from the campaign progress
/// (`HiveNonogramLocalService`): custom levels never touch the campaign
/// progress, coins or check-in streak. Everything is also kept in memory,
/// so reads are synchronous; if the box cannot be opened the store keeps
/// working in memory only (nothing is saved).
class CustomLevelStore {
  CustomLevelStore._(this._box, this._entries, this._progress, this._author);

  /// Store that saves nothing, for tests.
  CustomLevelStore.inMemory() : this._(null, {}, {}, '');

  /// Box name must never change: players' levels live in it.
  static const boxName = 'custom_levels_v1';
  static const _levelPrefix = 'level:';
  static const _progressPrefix = 'progress:';
  static const _authorKey = 'author';

  final Box<dynamic>? _box;
  final Map<String, CustomLevelEntry> _entries;
  final Map<String, NonogramBoardSnapshot> _progress;
  String _author;

  /// Opens the box (Hive must be initialized) and reads everything.
  /// Unreadable records are skipped, not fatal.
  static Future<CustomLevelStore> load() async {
    Box<dynamic>? box;
    try {
      box = await Hive.openBox<dynamic>(boxName);
    } catch (_) {
      return CustomLevelStore.inMemory();
    }
    final entries = <String, CustomLevelEntry>{};
    final progress = <String, NonogramBoardSnapshot>{};
    for (final key in box.keys.whereType<String>()) {
      final raw = box.get(key);
      if (raw is! Map) continue;
      final map = Map<String, dynamic>.from(raw);
      try {
        if (key.startsWith(_levelPrefix)) {
          final entry = CustomLevelEntry.fromMap(map);
          entries[entry.id] = entry;
        } else if (key.startsWith(_progressPrefix)) {
          progress[key.substring(_progressPrefix.length)] =
              NonogramBoardSnapshot.fromMap(map);
        }
      } catch (_) {}
    }
    final author = box.get(_authorKey);
    return CustomLevelStore._(
      box,
      entries,
      progress,
      author is String ? author : '',
    );
  }

  Iterable<CustomLevelEntry> get entries => _entries.values;

  CustomLevelEntry? entry(String id) => _entries[id];

  Future<void> putEntry(CustomLevelEntry entry) async {
    _entries[entry.id] = entry;
    await _box?.put('$_levelPrefix${entry.id}', entry.toMap());
  }

  /// Deletes the level and its unfinished game.
  Future<void> deleteEntry(String id) async {
    _entries.remove(id);
    _progress.remove(id);
    await _box?.deleteAll(['$_levelPrefix$id', '$_progressPrefix$id']);
  }

  NonogramBoardSnapshot? progress(String id) => _progress[id];

  Future<void> putProgress(String id, NonogramBoardSnapshot snapshot) async {
    _progress[id] = snapshot;
    await _box?.put('$_progressPrefix$id', snapshot.toMap());
  }

  Future<void> deleteProgress(String id) async {
    _progress.remove(id);
    await _box?.delete('$_progressPrefix$id');
  }

  /// Creator name typed last time, prefilled in the name dialog.
  String get author => _author;

  Future<void> putAuthor(String author) async {
    _author = author;
    await _box?.put(_authorKey, author);
  }
}
