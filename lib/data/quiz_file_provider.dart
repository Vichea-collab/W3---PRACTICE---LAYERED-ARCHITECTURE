import 'dart:convert';
import 'dart:io';

import 'package:uuid/uuid.dart';

import '../domain/quiz.dart';

class QuizRepository {
  final String filePath;
  final Uuid _uuid = Uuid();

  QuizRepository(this.filePath);

  Quiz readQuiz() {
    final file = File(filePath);
    final content = file.readAsStringSync();
    final data = jsonDecode(content) as Map<String, dynamic>;

    final quizId = data['id'] as String? ?? _uuid.v4();

    final questionsJson = (data['questions'] as List<dynamic>?) ?? [];
    final questions = questionsJson.map((q) {
      final map = q as Map<String, dynamic>;
      final id = map['id'] as String? ?? _uuid.v4();
      final title = map['title'] as String? ?? '';
      final choices = (map['choices'] as List<dynamic>? ?? [])
          .map((c) => c.toString())
          .toList();
      final goodChoice = map['goodChoice'] as String? ?? '';
      final points = map['points'] as int? ?? 1;
      return Question(
          id: id,
          title: title,
          choices: choices,
          goodChoice: goodChoice,
          points: points);
    }).toList();

    final quiz = Quiz(id: quizId, questions: questions);

    final submissions = data['submissions'] as List<dynamic>?;
    if (submissions != null) {
      for (var s in submissions) {
        final map = s as Map<String, dynamic>;
        final name = map['name'] as String? ?? '';
        final score = map['score'] as int? ?? 0;
        final points = map['points'] as int? ?? 0;
        quiz.playerScores
            .add(PlayerScore(name: name, score: score, points: points));
      }
    }

    return quiz;
  }

  void writeQuiz(Quiz quiz) {
    final map = <String, dynamic>{};

    map['id'] = quiz.id;

    map['questions'] = quiz.questions
        .map((q) => {
              'id': q.id,
              'title': q.title,
              'choices': q.choices,
              'goodChoice': q.goodChoice,
              'points': q.points,
            })
        .toList();

    if (quiz.playerScores.isNotEmpty) {
      map['submissions'] = quiz.playerScores
          .map((s) => {'name': s.name, 'score': s.score, 'points': s.points})
          .toList();
    } else {
      map['submissions'] = []; 
    }

    final file = File(filePath);
    final encoder = JsonEncoder.withIndent('  ');
    file.writeAsStringSync(encoder.convert(map));
  }
}
