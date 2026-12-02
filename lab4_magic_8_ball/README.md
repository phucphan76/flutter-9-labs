# Lab 4: Magic 8 Ball

Ứng dụng mô phỏng quả cầu tiên tri Magic 8 Ball, cho phép người dùng đặt câu hỏi và chạm vào quả cầu hoặc nút bấm để nhận câu trả lời ngẫu nhiên.

## Tính năng chính
- Hiển thị giao diện quả cầu 8-Ball từ bộ ảnh `assets/ball1.png` – `assets/ball5.png`.
- Sử dụng `dart:math` (`Random`) để chọn câu trả lời mới mỗi khi người dùng tương tác (đảm bảo mỗi lần bấm đều đổi câu trả lời khác với lần trước).
- Cập nhật giao diện tức thời qua `StatefulWidget` và `setState()`.

## Các thành phần Flutter sử dụng
- `StatefulWidget`, `Scaffold`, `AppBar`, `Center`, `Column`, `TextButton`, `ElevatedButton`, `Image.asset`, `dart:math`.

## Cách chạy
```bash
cd lab4_magic_8_ball
flutter pub get
flutter run
```
