import 'dart:io';

import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;

  QuizConsole({required this.quiz});

  void startQuiz() {
    print('--- Welcome to the Quiz ---\n');

    while (true) {
      stdout.write('Your name: ');
      String? playerName = stdin.readLineSync();

      if (playerName == null || playerName.isEmpty) {
        print('--- Quiz Finished ---');
        // Display all player scores before exiting
        displayAllScores();
        break;
      }

      quiz.setCurrentPlayer(playerName);

      for (var question in quiz.questions) {
        print('Question: ${question.title} - ( ${question.points} points)');
        print('Choices: ${question.choices}');
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        // Check for null input
        if (userInput != null && userInput.isNotEmpty) {
          Answer answer =
              Answer(questionId: question.id, answerChoice: userInput);
          quiz.addAnswer(answer);
        } else {
          print('No answer entered. Skipping question.');
        }

        print('');
      }

      int score = quiz.getScoreInPercentage();
      print('$playerName, your score in percentage: $score %');
      print(
          '$playerName, your score in points: ${quiz.getEarnedPoints()} / ${quiz.getTotalPoints()}');

      // Save the player's score
      quiz.savePlayerScore();

      // Display all scores after each player
      displayAllScores();
      print(''); // Empty line for better readability
    }
  }

  void displayAllScores() {
    for (var playerScore in quiz.getPlayerScores()) {
      print('Player: ${playerScore.name}\tScore:${playerScore.score}');
    }
  }
}
