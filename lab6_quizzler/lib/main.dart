import 'package:flutter/material.dart';
import 'quiz_brain.dart';

void main() {
  runApp(const QuizzlerApp());
}

class QuizzlerApp extends StatelessWidget {
  const QuizzlerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizzler',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final QuizBrain _quizBrain = QuizBrain();
  final List<Icon> _scoreKeeper = [];
  int _correctCount = 0;

  void _checkAnswer(bool userPickedAnswer) {
    final bool correctAnswer = _quizBrain.getCorrectAnswer();
    final bool isLastQuestion = _quizBrain.isFinished();

    setState(() {
      if (userPickedAnswer == correctAnswer) {
        _correctCount++;
        _scoreKeeper.add(
          const Icon(Icons.check, color: Colors.green, size: 22),
        );
      } else {
        _scoreKeeper.add(
          const Icon(Icons.close, color: Colors.red, size: 22),
        );
      }

      if (!isLastQuestion) {
        _quizBrain.nextQuestion();
      }
    });

    if (isLastQuestion) {
      final int finalScore = _correctCount;
      final int total = _quizBrain.totalQuestions;
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: const Color(0xFF262626),
          title: const Text(
            'Hoàn thành!',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Bạn đã trả lời đúng $finalScore/$total câu hỏi.',
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                setState(() {
                  _quizBrain.reset();
                  _scoreKeeper.clear();
                  _correctCount = 0;
                });
              },
              child: const Text(
                'Chơi lại',
                style: TextStyle(color: Colors.greenAccent, fontSize: 16),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: Text(
                _quizBrain.getQuestionText(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 23.0,
                  color: Colors.white,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
              ),
              onPressed: () => _checkAnswer(true),
              child: const Text(
                'Đúng',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0),
                ),
              ),
              onPressed: () => _checkAnswer(false),
              child: const Text(
                'Sai',
                style: TextStyle(
                  fontSize: 20.0,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 36,
          child: Row(
            children: _scoreKeeper,
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
