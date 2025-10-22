import 'package:my_first_project/domain/quiz.dart';
import 'package:test/test.dart';

main() {
  test('Quiz with different point values', () {
    Question q1 = Question(
        id: 'q1',
        title: "4-2",
        choices: ["1", "2", "3"],
        goodChoice: "2",
        points: 10);
    Question q2 = Question(
        id: 'q2',
        title: "4+2",
        choices: ["1", "2", "3"],
        goodChoice: "6",
        points: 50);

    Quiz quiz = Quiz(id: 'quiz1', questions: [q1, q2]);

    quiz.addAnswer(Answer(questionId: q1.id, answerChoice: "2"));
    quiz.addAnswer(Answer(questionId: q2.id, answerChoice: "6"));

    expect(quiz.getScoreInPercentage(), equals(100));

    expect(quiz.getTotalPoints(), equals(60));
    expect(quiz.getEarnedPoints(), equals(60));
  });
}
