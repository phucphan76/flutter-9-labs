# Flutter 9 Labs Collection

Bộ 9 bài thực hành lập trình ứng dụng di động đa nền tảng bằng **Flutter & Dart** (từ cơ bản đến nâng cao: quản lý tài nguyên, `StatefulWidget`, phát âm thanh, lập trình hướng đối tượng, kiến trúc module hóa, điều hướng đa màn hình, gọi REST API và định vị GPS).

- **Flutter SDK**: 3.41.9 (channel stable)
- **Dart SDK**: 3.11.5
- **Kiến trúc lưu trữ**: 9 dự án Flutter độc lập trong 1 monorepo, mỗi bài có `pubspec.yaml`, tài nguyên và kiểm thử riêng.
- **Video demo & Báo cáo tổng hợp (`.docx` / `.pdf`)**: Đính kèm trong thư mục Google Drive nộp bài (không đẩy file `.mp4` dung lượng lớn lên Git).

---

## Danh sách 9 bài Lab

| # | Tên bài Lab | Thư mục | Trọng tâm kiến thức |
| :-: | :--- | :--- | :--- |
| 1 | **I Am Rich** | [`lab1_i_am_rich/`](./lab1_i_am_rich) | `MaterialApp`, `Scaffold`, `AppBar`, `Image.asset`, khai báo `images/` & `cupertino_icons` |
| 2 | **MiCard** | [`lab2_mi_card/`](./lab2_mi_card) | `Column`, `Card`, `ListTile`, `ClipOval`, ảnh đại diện & custom fonts trong `pubspec.yaml` |
| 3 | **Dice** | [`lab3_dice/`](./lab3_dice) | `StatefulWidget`, `setState()`, `ElevatedButton`, `dart:math` (`Random`), `assets/` |
| 4 | **Magic 8 Ball** | [`lab4_magic_8_ball/`](./lab4_magic_8_ball) | `StatefulWidget`, cập nhật trạng thái ngẫu nhiên từ 5 ảnh quả cầu tiên tri |
| 5 | **Xylophone** | [`lab5_xylophone/`](./lab5_xylophone) | `Expanded`, `TextButton`, hiệu ứng tương tác, phát 7 nốt nhạc `.wav` qua `audioplayers` |
| 6 | **Quizzler** | [`lab6_quizzler/`](./lab6_quizzler) | OOP (`Question`, `QuizBrain`), câu hỏi Đúng/Sai tiếng Việt, `scoreKeeper`, reset trò chơi |
| 7 | **Destini** | [`lab7_destini/`](./lab7_destini) | OOP (`Story`, `StoryBrain`), rẽ nhánh bằng `nextStory1`/`nextStory2`, `Visibility`, ảnh nền |
| 8 | **BMI Calculator** | [`lab8_bmi_calculator/`](./lab8_bmi_calculator) | Tổ chức module (`components/`, `screens/`, `constants.dart`), `SliderTheme`, `Navigator.push/pop` |
| 9 | **Clima (Weather App)** | [`lab9_clima/`](./lab9_clima) | OpenWeatherMap REST API (`http`), phân tích JSON, GPS (`geolocator`), `flutter_spinkit` |

---

## Chi tiết & Ảnh chụp màn hình từng bài Lab

### Lab 1: I Am Rich
Ứng dụng Flutter cơ bản hiển thị tiêu đề **I Am Rich** trên AppBar màu cam và hình ảnh viên kim cương từ thư mục `images/diamond.png`.
- Xem chi tiết: [`lab1_i_am_rich/README.md`](./lab1_i_am_rich/README.md)

<p align="center">
  <img src="screenshots/lab1_i_am_rich.png" alt="Lab 1 I Am Rich" width="240" />
</p>

### Lab 2: MiCard
Danh thiếp kỹ thuật số hiển thị ảnh đại diện tròn (`images/avatar.png`), tên **Thanh Phuc** dùng font `DisplayItalic`, chức danh **FLUTTER DEVELOPER** và hai thẻ liên hệ (`Card` + `ListTile`).
- Xem chi tiết: [`lab2_mi_card/README.md`](./lab2_mi_card/README.md)

<p align="center">
  <img src="screenshots/lab2_mi_card.png" alt="Lab 2 MiCard" width="240" />
</p>

### Lab 3: Dice
Mô phỏng lắc hai viên xúc xắc ngẫu nhiên với `dart:math`, hỗ trợ chạm trực tiếp từng viên xúc xắc hoặc nhấn nút **Roll Dice**.
- Xem chi tiết: [`lab3_dice/README.md`](./lab3_dice/README.md)

<p align="center">
  <img src="screenshots/lab3_dice_1.png" alt="Lab 3 Dice Initial" width="240" />
  <img src="screenshots/lab3_dice_2.png" alt="Lab 3 Dice Rolled" width="240" />
</p>

### Lab 4: Magic 8 Ball
Quả cầu tiên tri Magic 8 Ball thay đổi ngẫu nhiên giữa 5 câu trả lời khi người dùng chạm vào quả cầu hoặc nhấn nút **Ask the 8 Ball**.
- Xem chi tiết: [`lab4_magic_8_ball/README.md`](./lab4_magic_8_ball/README.md)

<p align="center">
  <img src="screenshots/lab4_magic_8_ball_1.png" alt="Lab 4 Magic 8 Ball 1" width="240" />
  <img src="screenshots/lab4_magic_8_ball_2.png" alt="Lab 4 Magic 8 Ball 2" width="240" />
</p>

### Lab 5: Xylophone
Đàn Xylophone 7 phím màu sắc phát 7 nốt nhạc C4–B4 (`assets/note1.wav` – `note7.wav`) thông qua thư viện `audioplayers` kết hợp hiệu ứng phản hồi chạm.
- Xem chi tiết: [`lab5_xylophone/README.md`](./lab5_xylophone/README.md)

<p align="center">
  <img src="screenshots/lab5_xylophone.png" alt="Lab 5 Xylophone" width="240" />
</p>

### Lab 6: Quizzler
Trò chơi trắc nghiệm Đúng/Sai tiếng Việt quản lý bằng `Question` và `QuizBrain`, hiển thị chuỗi kết quả ✓/✘ (`scoreKeeper`) và tự động tổng kết, khởi động lại sau khi hoàn thành.
- Xem chi tiết: [`lab6_quizzler/README.md`](./lab6_quizzler/README.md)

<p align="center">
  <img src="screenshots/lab6_quizzler_1.png" alt="Lab 6 Quizzler Question" width="220" />
  <img src="screenshots/lab6_quizzler_2.png" alt="Lab 6 Quizzler Progress" width="220" />
  <img src="screenshots/lab6_quizzler_3.png" alt="Lab 6 Quizzler Summary" width="220" />
</p>

### Lab 7: Destini
Truyện tương tác phân nhánh tiếng Việt quản lý bằng `Story` và `StoryBrain`, sử dụng hình nền `images/background.png` và widget `Visibility` để ẩn nút lựa chọn thứ hai khi đến kết thúc.
- Xem chi tiết: [`lab7_destini/README.md`](./lab7_destini/README.md)

<p align="center">
  <img src="screenshots/lab7_destini_1.png" alt="Lab 7 Destini Start" width="220" />
  <img src="screenshots/lab7_destini_2.png" alt="Lab 7 Destini Branch" width="220" />
  <img src="screenshots/lab7_destini_3.png" alt="Lab 7 Destini Ending" width="220" />
</p>

### Lab 8: BMI Calculator
Ứng dụng tính chỉ số BMI theo kiến trúc tách module (`components/`, `screens/`, `constants.dart`, `calculator_brain.dart`), điều chỉnh chiều cao bằng `Slider`, cân nặng/tuổi bằng `RoundIconButton` và điều hướng sang màn hình kết quả `ResultsPage`.
- Xem chi tiết: [`lab8_bmi_calculator/README.md`](./lab8_bmi_calculator/README.md)

<p align="center">
  <img src="screenshots/lab8_bmi_input.png" alt="Lab 8 BMI Input" width="240" />
  <img src="screenshots/lab8_bmi_result.png" alt="Lab 8 BMI Result" width="240" />
</p>

### Lab 9: Clima (Weather App)
Ứng dụng thời tiết gọi **OpenWeatherMap API** (`http`), lấy vị trí hiện tại bằng GPS (`geolocator`), hiển thị trạng thái tải (`flutter_spinkit`) và tìm kiếm thời tiết theo tên thành phố.
- Xem chi tiết: [`lab9_clima/README.md`](./lab9_clima/README.md)

<p align="center">
  <img src="screenshots/lab9_clima_1.png" alt="Lab 9 Clima GPS" width="220" />
  <img src="screenshots/lab9_clima_2.png" alt="Lab 9 Clima London" width="220" />
  <img src="screenshots/lab9_clima_3.png" alt="Lab 9 Clima Hanoi" width="220" />
</p>

---

## Hướng dẫn chạy & kiểm thử

### Chạy từng bài Lab (Lab 1 – Lab 8)
```bash
cd lab1_i_am_rich   # thay bằng thư mục lab tương ứng
flutter pub get
flutter run
```

### Chạy Lab 9 (Clima – cần OpenWeatherMap API Key)
```bash
cd lab9_clima
flutter pub get
flutter run --dart-define=OWM_API_KEY=YOUR_OPENWEATHERMAP_API_KEY
```

### Kiểm tra phân tích tĩnh và unit/widget test
```bash
flutter analyze lab1_i_am_rich lab2_mi_card lab3_dice lab4_magic_8_ball lab5_xylophone lab6_quizzler lab7_destini lab8_bmi_calculator lab9_clima
```
Mỗi bài lab đều có bộ kiểm thử tự động trong thư mục `test/widget_test.dart` (chạy bằng `flutter test` bên trong thư mục bài lab).
