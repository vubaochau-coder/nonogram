import 'package:nonogram/engine/custom_level/custom_level.dart';

/// Where a saved custom level comes from.
enum CustomLevelOrigin {
  /// Drawn on this phone ("Của tôi").
  mine,

  /// Scanned from a friend's QR code ("Nhận được").
  received,
}

/// What the level lists show next to a custom level.
enum CustomLevelStatus {
  /// Mine, saved without checking the rules ("Nháp"). Cannot be shared.
  draft,

  /// Mine, passed every rule ("Đã kiểm tra"). Can be shared.
  checked,

  /// Received and never started ("Mới").
  unplayed,

  /// Received and started ("Đang chơi").
  playing,

  /// Received and solved at least once ("Đã giải").
  solved,
}

/// A custom level saved on this phone, with its play record.
final class CustomLevelEntry {
  const CustomLevelEntry({
    required this.id,
    required this.origin,
    required this.level,
    required this.createdAt,
    required this.updatedAt,
    this.checked = false,
    this.startedAt,
    this.solvedAt,
    this.bestMs,
  });

  /// `m-…` for mine, `r-…` (from the level code) for received ones.
  final String id;
  final CustomLevelOrigin origin;
  final CustomLevel level;

  /// Passed every rule (`CustomLevelRules.allIssues`). Received levels are
  /// checked before they are saved, so they are always checked.
  final bool checked;

  /// When it was drawn, or received.
  final DateTime createdAt;

  /// Last edit (mine) or last time it was received again.
  final DateTime updatedAt;

  /// First move on the board; null while never played.
  final DateTime? startedAt;
  final DateTime? solvedAt;

  /// Fastest solve, in milliseconds of play time.
  final int? bestMs;

  CustomLevelStatus get status => switch (origin) {
    CustomLevelOrigin.mine =>
      checked ? CustomLevelStatus.checked : CustomLevelStatus.draft,
    CustomLevelOrigin.received =>
      solvedAt != null
          ? CustomLevelStatus.solved
          : startedAt != null
          ? CustomLevelStatus.playing
          : CustomLevelStatus.unplayed,
  };

  CustomLevelEntry copyWith({
    CustomLevel? level,
    bool? checked,
    DateTime? updatedAt,
    DateTime? startedAt,
    DateTime? solvedAt,
    int? bestMs,
    bool clearPlay = false,
  }) {
    return CustomLevelEntry(
      id: id,
      origin: origin,
      level: level ?? this.level,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      checked: checked ?? this.checked,
      startedAt: clearPlay ? null : startedAt ?? this.startedAt,
      solvedAt: clearPlay ? null : solvedAt ?? this.solvedAt,
      bestMs: clearPlay ? null : bestMs ?? this.bestMs,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'origin': origin.name,
    'title': level.title,
    'author': level.author,
    'solution': [for (final row in level.solution) row.join()],
    'pinned': [
      for (final p in level.pinned) [p.row, p.col],
    ],
    'checked': checked,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'startedAt': startedAt?.toIso8601String(),
    'solvedAt': solvedAt?.toIso8601String(),
    'bestMs': bestMs,
  };

  /// Throws when [map] is not a saved entry; callers skip such entries.
  factory CustomLevelEntry.fromMap(Map<String, dynamic> map) {
    DateTime? date(String key) =>
        map[key] == null ? null : DateTime.parse(map[key] as String);
    final level = CustomLevel(
      title: map['title'] as String,
      author: map['author'] as String? ?? '',
      solution: [
        for (final row in map['solution'] as List)
          [for (final ch in (row as String).split('')) ch == '1' ? 1 : 0],
      ],
      pinned: {
        for (final p in map['pinned'] as List? ?? const [])
          (row: (p as List)[0] as int, col: p[1] as int),
      },
    );
    return CustomLevelEntry(
      id: map['id'] as String,
      origin: CustomLevelOrigin.values.byName(map['origin'] as String),
      level: level,
      checked: map['checked'] as bool? ?? false,
      createdAt: date('createdAt')!,
      updatedAt: date('updatedAt')!,
      startedAt: date('startedAt'),
      solvedAt: date('solvedAt'),
      bestMs: (map['bestMs'] as num?)?.toInt(),
    );
  }
}
