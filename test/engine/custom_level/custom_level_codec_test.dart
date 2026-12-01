import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/engine/custom_level/codec/base32.dart';
import 'package:nonogram/engine/custom_level/codec/custom_level_codec.dart';
import 'package:nonogram/engine/custom_level/custom_level.dart';
import 'package:nonogram/engine/custom_level/custom_level_rules.dart';

import 'custom_level_fixtures.dart';

void main() {
  void expectSame(CustomLevel actual, CustomLevel expected) {
    expect(actual.title, expected.title);
    expect(actual.author, expected.author);
    expect(actual.solution, expected.solution);
    expect(actual.pinned, expected.pinned);
  }

  Matcher throwsFormat(CustomLevelFormatError error) => throwsA(
    isA<CustomLevelFormatException>().having((e) => e.error, 'error', error),
  );

  test('round-trips a level with title, author and pins', () {
    final original = level(
      catRows,
      title: 'Mèo nhà mình',
      author: 'Bảo',
      pinned: {(row: 2, col: 5), (row: 0, col: 1)},
    );
    final code = CustomLevelCodec.encode(original);
    expect(code, startsWith('NONO1-'));
    expect(code, matches(RegExp(r'^NONO1-[A-Z2-7]+$')));
    expectSame(CustomLevelCodec.decode(code), original);
  });

  test('round-trips random levels of every allowed shape', () {
    final random = Random(7);
    for (var t = 0; t < 200; t++) {
      final rows = 5 + random.nextInt(46);
      final cols = 5 + random.nextInt(46);
      final solution = [
        for (var r = 0; r < rows; r++)
          [for (var c = 0; c < cols; c++) random.nextInt(2)],
      ];
      final original = CustomLevel(
        title: 'L$t',
        author: t.isEven ? '' : 'A$t',
        solution: solution,
        pinned: {(row: rows - 1, col: cols - 1), (row: 0, col: 0)},
      );
      expectSame(
        CustomLevelCodec.decode(CustomLevelCodec.encode(original)),
        original,
      );
    }
  });

  test('worst case code has the documented maximum length', () {
    final full = List.generate(50, (_) => List.filled(50, 1));
    final worst = CustomLevel(
      title: 'ế' * CustomLevelRules.maxTitleChars,
      author: 'ữ' * CustomLevelRules.maxAuthorChars,
      solution: full,
      pinned: {for (var i = 0; i < 20; i++) (row: 49, col: 30 + i)},
    );
    expect(CustomLevelRules.structureIssues(worst), isEmpty);
    expect(
      CustomLevelCodec.encode(worst).length,
      CustomLevelCodec.maxCodeLength,
    );
  });

  test('a small level makes a short code', () {
    final code = CustomLevelCodec.encode(level(catRows, title: 'Cat'));
    expect(code.length, lessThan(60));
  });

  test('accepts lowercase and surrounding spaces', () {
    final code = CustomLevelCodec.encode(level(catRows));
    expectSame(
      CustomLevelCodec.decode('  ${code.toLowerCase()}\n'),
      level(catRows),
    );
  });

  group('rejects', () {
    late String code;
    setUp(() => code = CustomLevelCodec.encode(level(catRows, title: 'Cat')));

    test('other QR codes', () {
      expect(
        () => CustomLevelCodec.decode('https://example.com'),
        throwsFormat(CustomLevelFormatError.notALevelCode),
      );
    });

    test('codes from a newer format', () {
      expect(
        () => CustomLevelCodec.decode(code.replaceFirst('NONO1-', 'NONO2-')),
        throwsFormat(CustomLevelFormatError.unsupportedVersion),
      );
    });

    test('a changed character', () {
      final i = code.length - 10;
      final swapped = code[i] == 'A' ? 'B' : 'A';
      final broken = code.replaceRange(i, i + 1, swapped);
      expect(
        () => CustomLevelCodec.decode(broken),
        throwsFormat(CustomLevelFormatError.corrupted),
      );
    });

    test('a truncated code', () {
      expect(
        () => CustomLevelCodec.decode(code.substring(0, code.length - 3)),
        throwsFormat(CustomLevelFormatError.corrupted),
      );
    });

    test('characters outside Base32', () {
      expect(
        () => CustomLevelCodec.decode('${code}1'),
        throwsFormat(CustomLevelFormatError.corrupted),
      );
    });

    test('an empty payload', () {
      expect(
        () => CustomLevelCodec.decode('NONO1-'),
        throwsFormat(CustomLevelFormatError.corrupted),
      );
    });
  });

  group('Base32', () {
    test('matches RFC 4648 test vectors', () {
      const vectors = {
        '': '',
        'f': 'MY',
        'fo': 'MZXQ',
        'foo': 'MZXW6',
        'foob': 'MZXW6YQ',
        'fooba': 'MZXW6YTB',
        'foobar': 'MZXW6YTBOI',
      };
      vectors.forEach((plain, encoded) {
        expect(Base32.encode(plain.codeUnits), encoded);
        expect(Base32.decode(encoded), plain.codeUnits);
      });
    });

    test('rejects non-zero padding bits', () {
      expect(() => Base32.decode('MZ'), throwsFormatException);
    });
  });
}
