import 'package:flutter_test/flutter_test.dart';
import 'package:numeriq/content/content_loader.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads math pack topic map and deep fractions lesson', () async {
    final repo = ContentRepository();
    await repo.load();

    expect(repo.manifest.packId, 'math_pack_v1');
    expect(repo.nodes.length, greaterThanOrEqualTo(10));
    expect(repo.nodes.any((n) => n.id == 'P3.FRAC.EQUAL.01'), isTrue);

    final node = repo.nodeById('P3.FRAC.EQUAL.01')!;
    final lesson = await repo.loadLesson(node);
    expect(lesson.blocks, isNotEmpty);
    expect(lesson.blocks.any((b) => b.type == 'exit_ticket'), isTrue);
  });
}
