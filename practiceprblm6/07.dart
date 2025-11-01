import 'dart:io';

class Question {
  String questionText;
  String answer;

  Question(this.questionText, this.answer);
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void start() {
    for (var q in questions) {
      print(q.questionText);
      String? userAns = stdin.readLineSync();

      if (userAns != null && userAns.toLowerCase() == q.answer.toLowerCase()) {
        print('✅ Correct!\n');
        score++;
      } else {
        print('❌ Wrong! Correct answer: ${q.answer}\n');
      }
    }

    print('🎯 Your final score: $score / ${questions.length}');
  }
}

void main() {
  var q1 = Question('What is the capital of Bangladesh?', 'Dhaka');
  var q2 = Question('Which language is used in Flutter?', 'Dart');
  var q3 = Question('What is 5 + 3?', '8');

  var quiz = Quiz([q1, q2, q3]);
  quiz.start();
}
