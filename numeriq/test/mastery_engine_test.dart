import 'package:flutter_test/flutter_test.dart';
import 'package:numeriq/content/mastery_engine.dart';

void main() {
  group('MasteryEngine', () {
    final engine = MasteryEngine();

    test('not mastered below min attempts', () {
      expect(engine.isMastered([true, true, true]), isFalse);
    });

    test('mastered at >=80% with enough attempts', () {
      expect(
        engine.isMastered([true, true, true, true, true, true, false, true]),
        isTrue,
      );
    });

    test('suggests catch up when weak', () {
      final action = engine.suggest(
        recentResults: [false, false, true, false],
        sessionAccuracy: 0.25,
      );
      expect(action, MasteryAction.catchUp);
    });

    test('suggests level up when mastered', () {
      final recent = List.filled(8, true);
      final action = engine.suggest(
        recentResults: recent,
        sessionAccuracy: 0.85,
      );
      expect(action, MasteryAction.levelUp);
    });

    test('suggests challenge me when high mastery', () {
      final recent = List.filled(8, true);
      final action = engine.suggest(
        recentResults: recent,
        sessionAccuracy: 0.95,
      );
      expect(action, MasteryAction.challengeMe);
    });
  });
}
