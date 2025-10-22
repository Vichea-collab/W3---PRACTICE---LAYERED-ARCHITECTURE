class Question {
  final String id;
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int points;
  Question(
      {required this.id,
      required this.title,
      required this.choices,
      required this.goodChoice,
      this.points = 1});
}

class Answer {
  final String questionId;
  final String answerChoice;
  Answer({required this.questionId, required this.answerChoice});
  bool isGood(Question question) {
    return this.answerChoice == question.goodChoice;
  }
}

class PlayerScore {
  final String name;
  final int score;
  final int points;
  PlayerScore({required this.name, required this.score, required this.points});
}

class Quiz {
  final String id;
  List<Question> questions;
  List<Answer> answers = [];
  List<PlayerScore> playerScores = [];
  String? currentPlayer;
  Quiz({required this.id, required this.questions});
  void setCurrentPlayer(String name) {
    currentPlayer = name;
    answers.clear();
  }

  void addAnswer(Answer answer) {
    this.answers.add(answer);
  }

  void savePlayerScore() {
    if (currentPlayer != null) {
      playerScores.removeWhere((score) => score.name == currentPlayer);
      playerScores.add(PlayerScore(
        name: currentPlayer!,
        score: getScoreInPercentage(),
        points: getEarnedPoints(),
      ));
    }
  }

  List<PlayerScore> getPlayerScores() {
    return List.from(playerScores);
  }

  int getTotalPoints() {
    int totalPoints = 0;
    for (var question in questions) {
      totalPoints += question.points;
    }
    return totalPoints;
  }

  int getEarnedPoints() {
    int earnedPoints = 0;
    for (Answer answer in answers) {
      final q = getQuestionById(answer.questionId);
      if (q != null && answer.isGood(q)) {
        earnedPoints += q.points;
      }
    }
    return earnedPoints;
  }

  int getScoreInPercentage() {
    int totalPoints = getTotalPoints();
    if (totalPoints == 0) return 0;
    return ((getEarnedPoints() / totalPoints) * 100).toInt();
  }

  Question? getQuestionById(String id) {
    try {
      return questions.firstWhere((q) => q.id == id);
    } catch (e) {
      return null;
    }
  }

  String? getChoiceForQuestion(String questionId, int choiceIndex) {
    final q = getQuestionById(questionId);
    if (q == null) return null;
    if (choiceIndex < 0 || choiceIndex >= q.choices.length) return null;
    return q.choices[choiceIndex];
  }
}
