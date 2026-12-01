import 'dart:async';
import 'dart:math';

import 'package:nonogram/engine/custom_level/codec/crc32.dart';
import 'package:nonogram/engine/custom_level/codec/custom_level_codec.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';
import 'package:nonogram/engine/custom_level/custom_level_solvability.dart';
import 'package:nonogram/models/custom_level_entry.dart';
import 'package:nonogram/models/nonogram_board_snapshot.dart';

import 'custom_level_receive_result.dart';
import 'custom_level_store.dart';

/// The player's custom levels: drawing, sharing, receiving and playing them
/// (see `docs/custom_levels.md`).
class CustomLevelRepository {
  CustomLevelRepository(
    this._store, {
    DateTime Function()? now,
    Random? random,
    this.solvability = const CustomLevelSolvability(),
  }) : _now = now ?? DateTime.now,
       _random = random ?? Random();

  final CustomLevelStore _store;
  final DateTime Function() _now;
  final Random _random;
  final CustomLevelSolvability solvability;

  final _changes = StreamController<void>.broadcast(sync: true);

  /// Fires after every change, for open lists to refresh.
  Stream<void> get changes => _changes.stream;

  /// "Của tôi", last edited first.
  List<CustomLevelEntry> get mine => _sorted(CustomLevelOrigin.mine);

  /// "Nhận được": unsolved ones first, then latest received first.
  List<CustomLevelEntry> get received => _sorted(CustomLevelOrigin.received);

  CustomLevelEntry? byId(String id) => _store.entry(id);

  // --- Mine ---

  /// "Lưu nháp": saves without checking the rules. [id] updates an own
  /// level; null creates one.
  Future<CustomLevelEntry> saveDraft(CustomLevel level, {String? id}) =>
      _saveMine(level, id: id, checked: false);

  /// Saves a level the editor has checked (`CustomLevelRules.allIssues`,
  /// run in an isolate since solving is slow), so it can be shared.
  /// Re-checks the cheap structure rules; throws [ArgumentError] on any.
  Future<CustomLevelEntry> saveChecked(CustomLevel level, {String? id}) {
    final issues = CustomLevelRules.structureIssues(level);
    if (issues.isNotEmpty) {
      throw ArgumentError.value(issues, 'level', 'Breaks the rules');
    }
    return _saveMine(level, id: id, checked: true);
  }

  /// QR code text of a checked level of mine.
  String shareCode(CustomLevelEntry entry) {
    if (entry.origin != CustomLevelOrigin.mine || !entry.checked) {
      throw ArgumentError.value(entry.id, 'entry', 'Not a checked own level');
    }
    return CustomLevelCodec.encode(entry.level);
  }

  Future<CustomLevelEntry> _saveMine(
    CustomLevel level, {
    String? id,
    required bool checked,
  }) async {
    final old = id == null ? null : _store.entry(id);
    if (id != null && old?.origin != CustomLevelOrigin.mine) {
      throw ArgumentError.value(id, 'id', 'Not an own level');
    }
    final now = _now();
    final entry = CustomLevelEntry(
      id: old?.id ?? _newOwnId(now),
      origin: CustomLevelOrigin.mine,
      level: level,
      checked: checked,
      createdAt: old?.createdAt ?? now,
      updatedAt: now,
    );
    // An edited picture makes any test game on the old one meaningless.
    await _store.deleteProgress(entry.id);
    await _store.putEntry(entry);
    _changes.add(null);
    return entry;
  }

  String _newOwnId(DateTime now) =>
      'm-${now.microsecondsSinceEpoch.toRadixString(36)}'
      '${_random.nextInt(1 << 20).toRadixString(36)}';

  // --- Received ---

  /// Reads a scanned code, checks every rule and saves the level.
  Future<CustomLevelReceiveResult> receive(String code) async {
    final CustomLevel level;
    try {
      level = CustomLevelCodec.decode(code);
    } on CustomLevelFormatException catch (e) {
      return CustomLevelUnreadable(e.error);
    }
    final issues = CustomLevelRules.allIssues(level, solvability: solvability);
    if (issues.isNotEmpty) return CustomLevelInvalid(issues);

    final canonical = CustomLevelCodec.encode(level);
    for (final own in _store.entries) {
      if (own.origin == CustomLevelOrigin.mine &&
          own.checked &&
          CustomLevelCodec.encode(own.level) == canonical) {
        return CustomLevelIsOwn(own);
      }
    }
    final id = receivedId(canonical);
    final known = _store.entry(id);
    if (known != null) return CustomLevelAlreadyReceived(known);

    final now = _now();
    final entry = CustomLevelEntry(
      id: id,
      origin: CustomLevelOrigin.received,
      level: level,
      checked: true,
      createdAt: now,
      updatedAt: now,
    );
    await _store.putEntry(entry);
    _changes.add(null);
    return CustomLevelReceived(entry);
  }

  /// Stable id of a received level: the same code always maps to the same
  /// entry. Two CRC-32 (of the code and of the code reversed) keep it short
  /// enough for a Hive key and make accidental clashes very unlikely.
  static String receivedId(String canonicalCode) {
    String hex(String text) =>
        Crc32.of(text.codeUnits).toRadixString(16).padLeft(8, '0');
    final reversed = canonicalCode.split('').reversed.join();
    return 'r-${hex(canonicalCode)}${hex(reversed)}';
  }

  // --- Both ---

  Future<void> delete(String id) async {
    await _store.deleteEntry(id);
    _changes.add(null);
  }

  /// Unfinished game on a custom level (one per level, unlike the campaign).
  NonogramBoardSnapshot? progress(String id) => _store.progress(id);

  /// Saves the unfinished game; the first save marks the level as started.
  Future<void> saveProgress(String id, NonogramBoardSnapshot snapshot) async {
    final entry = _store.entry(id);
    if (entry == null) return;
    await _store.putProgress(id, snapshot);
    if (entry.startedAt == null) {
      await _store.putEntry(entry.copyWith(startedAt: _now()));
      _changes.add(null);
    }
  }

  /// Records a solve and drops the unfinished game.
  Future<void> markSolved(String id, {required int elapsedMs}) async {
    final entry = _store.entry(id);
    if (entry == null) return;
    final now = _now();
    final best = entry.bestMs;
    await _store.deleteProgress(id);
    await _store.putEntry(
      entry.copyWith(
        startedAt: entry.startedAt ?? now,
        solvedAt: now,
        bestMs: best == null || elapsedMs < best ? elapsedMs : best,
      ),
    );
    _changes.add(null);
  }

  /// Creator name to prefill in the name dialog.
  String get authorName => _store.author;

  Future<void> saveAuthorName(String name) => _store.putAuthor(name.trim());

  List<CustomLevelEntry> _sorted(CustomLevelOrigin origin) {
    final list = _store.entries.where((e) => e.origin == origin).toList();
    int rank(CustomLevelEntry e) =>
        e.status == CustomLevelStatus.solved ? 1 : 0;
    list.sort((a, b) {
      final byStatus = rank(a).compareTo(rank(b));
      return byStatus != 0 ? byStatus : b.updatedAt.compareTo(a.updatedAt);
    });
    return list;
  }

  Future<void> dispose() => _changes.close();
}
