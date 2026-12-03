import 'package:flutter_test/flutter_test.dart';
import 'package:quizora/features/quiz/data/question_repository.dart';
import 'package:quizora/features/quiz/domain/question.dart';

void main() {
  englishTests();
  TestWidgetsFlutterBinding.ensureInitialized();

  test('bundled Arabic questions load through the real asset path', () async {
    final repo = await QuestionRepository.loadFromAssets();
    expect(repo.total, 2700);
    expect(repo.countFor('business'), 178);
    expect(repo.countFor('literature'), 175);
    expect(repo.countFor('history'), 175);
    expect(repo.countFor('egypt'), 189);
    expect(repo.countFor('science'), 163);
    expect(repo.countFor('science', difficulty: Difficulty.hard), 47);
    expect(repo.countFor('space'), 166);
    expect(repo.countFor('technology'), 175);
    expect(repo.countFor('movies'), 166);
    expect(repo.countFor('music'), 167);
    expect(repo.countFor('math'), 168);
    expect(repo.countFor('geography'), 169);
    expect(repo.countFor('nature'), 163);
    expect(repo.countFor('art'), 163);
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
