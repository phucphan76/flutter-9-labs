import 'question.dart';

class QuizBrain {
  int _questionNumber = 0;

  final List<Question> _questionBank = const [
    Question('Việt Nam có đường biên giới với Campuchia.', true),
    Question('Thủ đô của Việt Nam là Thành phố Hồ Chí Minh.', false),
    Question('Đỉnh Fansipan là ngọn núi cao nhất Việt Nam.', true),
    Question('Flutter sử dụng ngôn ngữ lập trình Java để xây dựng giao diện.', false),
    Question('Trái Đất quay quanh Mặt Trời theo quỹ đạo hình elip.', true),
    Question('Vịnh Hạ Long thuộc tỉnh Quảng Ninh của Việt Nam.', true),
    Question('Nước sôi ở nhiệt độ 50 độ C tại áp suất khí quyển tiêu chuẩn.', false),
    Question('Một tuần lễ có 7 ngày.', true),
    Question('Dart là ngôn ngữ lập trình được Google phát triển cho Flutter.', true),
    Question('Mặt Trăng tự phát ra ánh sáng giống như Mặt Trời.', false),
  ];

  int get totalQuestions => _questionBank.length;

  int get currentQuestionIndex => _questionNumber;

  void nextQuestion() {
    if (_questionNumber < _questionBank.length - 1) {
      _questionNumber++;
    }
  }

  String getQuestionText() {
    return _questionBank[_questionNumber].questionText;
  }

  bool getCorrectAnswer() {
    return _questionBank[_questionNumber].questionAnswer;
  }

  bool isFinished() {
    return _questionNumber >= _questionBank.length - 1;
  }

  void reset() {
    _questionNumber = 0;
  }
}
