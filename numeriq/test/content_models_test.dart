import 'package:flutter_test/flutter_test.dart';
import 'package:numeriq/content/models.dart';

void main() {
  test('LessonItem mcq scoring', () {
    final item = LessonItem(
      type: 'mcq',
      id: 'q1',
      correctId: 'b',
      choices: [
        LessonChoice(id: 'a', label: {'en': 'A'}),
        LessonChoice(id: 'b', label: {'en': 'B'}),
      ],
    );
    expect(item.isCorrect('b'), isTrue);
    expect(item.isCorrect('a'), isFalse);
  });

  test('multi_select scoring ignores order', () {
    final item = LessonItem(
      type: 'multi_select',
      id: 'q2',
      correctIds: ['a', 'c'],
    );
    expect(item.isCorrect(['c', 'a']), isTrue);
    expect(item.isCorrect(['a']), isFalse);
  });

  test('bar_split scoring', () {
    final item = LessonItem(
      type: 'bar_split',
      id: 'q3',
      parts: 3,
      correctFraction: '1/3',
    );
    expect(item.isCorrect({'parts': 3, 'fraction': '1/3'}), isTrue);
    expect(item.isCorrect({'parts': 2, 'fraction': '1/3'}), isFalse);
  });
}
