import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = const [
    Story(
      storyTitle:
          'Xe của bạn bị xẹp lốp trên một con đường vắng. Bạn quyết định đi nhờ xe. Một chiếc xe tải màu gỉ sét dừng lại bên cạnh bạn. Một người đàn ông với đôi mắt vô hồn mở cửa xe và hỏi: "Cần đi nhờ không?"',
      choice1: 'Đồng ý đi nhờ. Cảm ơn vì sự giúp đỡ!',
      choice2:
          'Khoan đã, tốt hơn là tôi nên hỏi anh ta trước xem anh ta có phải là kẻ giết người không.',
      nextStory1: 2,
      nextStory2: 1,
    ),
    Story(
      storyTitle:
          'Anh ta chậm rãi gật đầu, hoàn toàn không hề tỏ ra bối rối trước câu hỏi của bạn.',
      choice1: 'Ít nhất thì anh ta cũng thành thật. Tôi sẽ lên xe.',
      choice2: 'Khoan đã, tôi biết cách tự thay lốp xe mà.',
      nextStory1: 2,
      nextStory2: 3,
    ),
    Story(
      storyTitle:
          'Khi xe bắt đầu lăn bánh, người lạ mặt bắt đầu kể về mối quan hệ căng thẳng với mẹ anh ta. Anh ta ngày càng trở nên giận dữ và yêu cầu bạn mở hộp đựng đồ phía trước. Bên trong có một con dao đẫm máu, hai ngón tay đứt lìa và một cuốn băng nhạc của Elton John.',
      choice1: 'Tôi rất thích Elton John! Đưa cuốn băng cho anh ta.',
      choice2:
          'Hoặc là anh ta, hoặc là tôi! Bạn cầm lấy con dao và chống trả.',
      nextStory1: 5,
      nextStory2: 4,
    ),
    Story(
      storyTitle:
          'Thật là một quyết định cẩn trọng? Bạn tự thay lốp xe thành công và lái xe an toàn về nhà trước khi cơn bão kéo đến.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    Story(
      storyTitle:
          'Trong lúc giằng co, chiếc xe mất lái lao qua lan can và rơi xuống vực sâu. Phản xạ quá nóng vội khi ngồi cùng một tài xế nguy hiểm đã dẫn đến kết cục bi thảm.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
    Story(
      storyTitle:
          'Bạn và người lạ bất ngờ hòa giọng hát vang ca khúc "Can You Feel the Love Tonight". Anh ta đưa bạn đến thị trấn tiếp theo an toàn và còn hỏi bạn có biết chỗ nào vắng vẻ để nghỉ chân không.',
      choice1: 'Bắt đầu lại',
      choice2: '',
      nextStory1: 0,
      nextStory2: 0,
    ),
  ];

  String getStory() => _storyData[_storyNumber].storyTitle;

  String getChoice1() => _storyData[_storyNumber].choice1;

  String getChoice2() => _storyData[_storyNumber].choice2;

  void nextStory(int choiceNumber) {
    final Story current = _storyData[_storyNumber];
    if (_storyNumber == 3 || _storyNumber == 4 || _storyNumber == 5) {
      restart();
    } else if (choiceNumber == 1) {
      _storyNumber = current.nextStory1;
    } else if (choiceNumber == 2) {
      _storyNumber = current.nextStory2;
    }
  }

  void restart() {
    _storyNumber = 0;
  }

  bool buttonShouldBeVisible() {
    return _storyNumber == 0 || _storyNumber == 1 || _storyNumber == 2;
  }
}
