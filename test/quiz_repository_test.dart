import 'dart:io';

import 'package:my_first_project/data/quiz_file_provider.dart';
import 'package:my_first_project/domain/quiz.dart';
import 'package:test/test.dart';

void main() {
  test('write and read quiz JSON file', () {
    final tempDir = Directory.systemTemp.createTempSync('quiz_test_');
    final tempFile = File('${tempDir.path}/quiz.json');

    final q1 = Question(
        id: 'q1', title: 'A?', choices: ['a', 'b'], goodChoice: 'a', points: 1);
    final q2 = Question(
        id: 'q2', title: 'B?', choices: ['x', 'y'], goodChoice: 'y', points: 2);
    final quiz = Quiz(id: 'quiz1', questions: [q1, q2]);
    quiz.playerScores.add(PlayerScore(name: 'Alice', score: 50, points: 3));

    final repo = QuizRepository(tempFile.path);
    repo.writeQuiz(quiz);

    final loaded = repo.readQuiz();

    expect(loaded.id, equals(quiz.id));
    expect(loaded.questions.length, equals(2));
    expect(loaded.getQuestionById('q1')?.title, equals('A?'));
    expect(loaded.playerScores.length, equals(1));

    tempDir.deleteSync(recursive: true);
  });
}
