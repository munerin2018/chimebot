// 時報判定ロジック（chime_logic.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:chimebot/bot/chime_logic.dart';

void main() {
  group('時報のタイミング', () {
    test('毎正時（60分）は分が0のときだけ', () {
      expect(isChimeMinute(60, DateTime(2026, 6, 24, 14, 0)), isTrue);
      expect(isChimeMinute(60, DateTime(2026, 6, 24, 14, 30)), isFalse);
    });
    test('30分ごとは0分と30分', () {
      expect(isChimeMinute(30, DateTime(2026, 6, 24, 14, 0)), isTrue);
      expect(isChimeMinute(30, DateTime(2026, 6, 24, 14, 30)), isTrue);
      expect(isChimeMinute(30, DateTime(2026, 6, 24, 14, 15)), isFalse);
    });
    test('15分ごとは0/15/30/45分', () {
      expect(isChimeMinute(15, DateTime(2026, 6, 24, 14, 45)), isTrue);
      expect(isChimeMinute(15, DateTime(2026, 6, 24, 14, 20)), isFalse);
    });
  });

  group('鳴らすべきか', () {
    final t14 = DateTime(2026, 6, 24, 14, 0);

    test('オンで時報の分なら鳴らす', () {
      expect(shouldChime(true, 60, t14, null), isTrue);
    });
    test('オフなら鳴らさない', () {
      expect(shouldChime(false, 60, t14, null), isFalse);
    });
    test('同じ分に二度は鳴らさない', () {
      expect(shouldChime(true, 60, t14, t14), isFalse);
    });
  });

  test('読み上げ文', () {
    expect(announce(DateTime(2026, 6, 24, 9, 5)), 'ただいま 9時05分 です');
  });
}
