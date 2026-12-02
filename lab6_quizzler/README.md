# Lab 6: Quizzler

Ứng dụng trò chơi câu đố Đúng/Sai bằng tiếng Việt, áp dụng lập trình hướng đối tượng (`Question`, `QuizBrain`), quản lý trạng thái và phản hồi trực quan qua danh sách biểu tượng kết quả.

## Tính năng chính
- Hiển thị tuần tự 10 câu hỏi kiến thức phổ thông bằng tiếng Việt.
- Hai nút lựa chọn nổi bật: **Đúng** (màu xanh lá) và **Sai** (màu đỏ).
- Cập nhật thanh kết quả (`scoreKeeper`) bằng biểu tượng ✓ (đúng) hoặc ✘ (sai) sau mỗi câu trả lời.
- Hiển thị hộp thoại tổng kết điểm khi hoàn thành và đặt lại trò chơi về câu đầu tiên.

## Cấu trúc mã nguồn
- `lib/question.dart`: lớp `Question` lưu nội dung câu hỏi và đáp án.
- `lib/quiz_brain.dart`: lớp `QuizBrain` quản lý danh sách câu hỏi và trạng thái tiến trình.
- `lib/main.dart`: giao diện `QuizPage` và xử lý tương tác người dùng.

## Cách chạy
```bash
cd lab6_quizzler
flutter pub get
flutter run
```
