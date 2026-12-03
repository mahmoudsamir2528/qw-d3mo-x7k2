import 'package:flutter_test/flutter_test.dart';
import 'package:quizora/features/quiz/data/question_repository.dart';
import 'package:quizora/features/quiz/domain/question.dart';

void main() {
  englishTests();
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled Arabic questions load through the real asset path', () async {
    final repo = await QuestionRepository.loadFromAssets();
    expect(repo.total, 3750);
    expect(repo.countFor('general'), 230);
    expect(repo.countFor('business'), 228);
    expect(repo.countFor('literature'), 225);
    expect(repo.countFor('history'), 225);
    expect(repo.countFor('egypt'), 239);
    expect(repo.countFor('science'), 263);
    expect(repo.countFor('science', difficulty: Difficulty.hard), 75);
    expect(repo.countFor('space'), 216);
    expect(repo.countFor('technology'), 225);
    expect(repo.countFor('movies'), 266);
    expect(repo.countFor('music'), 217);
    expect(repo.countFor('math'), 218);
    expect(repo.countFor('geography'), 219);
    expect(repo.countFor('nature'), 263);
    expect(repo.countFor('art'), 263);
    expect(repo.all.every((q) => q.language == 'ar' && q.options.length == 4), isTrue);
  });
}

void englishTests() {
  test('English text is attached by stable id and keeps the same correct answer', () async {
    final ar = await QuestionRepository.loadFromAssets();
    final en = await QuestionRepository.loadLocalized('en');
    expect(en.total, ar.total);
    final arById = {for (final q in ar.all) q.id: q};
    for (final q in en.all) {
      final base = arById[q.id]!;
      expect(q.language, 'en', reason: q.id);
      expect(q.correctOptionId, base.correctOptionId, reason: q.id);
      expect(q.options.map((o) => o.id).toList(), base.options.map((o) => o.id).toList(), reason: q.id);
      expect(RegExp(r'[\u0600-\u06FF]').hasMatch(q.question), isFalse, reason: q.id);
    }
  });
}
