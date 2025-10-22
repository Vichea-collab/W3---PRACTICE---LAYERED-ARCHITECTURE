import 'domain/quiz.dart';
import 'ui/quiz_console.dart';
import 'data/quiz_file_provider.dart';

void main() {
  // List<Question> questions = [
  //   Question(
  //       id: 'q1',
  //       title: "Capital of France?",
  //       choices: ["Paris", "London", "Rome"],
  //       goodChoice: "Paris",
  //       points: 10),
  //   Question(
  //       id: 'q2',
  //       title: "2 + 2 = ?",
  //       choices: ["2", "4", "5"],
  //       goodChoice: "4",
  //       points: 50),
  // ];
  // Quiz quiz = Quiz(id: 'quiz1', questions: questions);
  // QuizConsole console = QuizConsole(quiz: quiz);

  // console.startQuiz();

  // Use QuizRepository to read from quiz_data.json
  final repo = QuizRepository('quiz_data.json');
  final quiz = repo.readQuiz();

  QuizConsole console = QuizConsole(quiz: quiz);
  console.startQuiz();

  repo.writeQuiz(quiz);
}
