# Lab 3: Dice

Ứng dụng mô phỏng lắc hai viên xúc xắc ngẫu nhiên bằng Flutter, minh họa cách sử dụng `StatefulWidget`, quản lý trạng thái bằng `setState()` và sinh số ngẫu nhiên với thư viện `dart:math`.

## Tính năng chính
- Hiển thị 2 viên xúc xắc từ thư mục tài nguyên `assets/dice1.png` – `assets/dice6.png`.
- Cho phép người dùng chạm trực tiếp vào viên xúc xắc hoặc nhấn nút **Roll Dice** (`ElevatedButton`) để tung xúc xắc ngẫu nhiên.
- Cập nhật ngay lập tức hình ảnh tương ứng với giá trị ngẫu nhiên từ 1 đến 6.

## Các thành phần Flutter sử dụng
- `StatefulWidget`, `Scaffold`, `AppBar`, `Center`, `Column`, `Row`, `Expanded`, `TextButton`, `ElevatedButton`, `Image.asset`, `dart:math` (`Random`).

## Cách chạy
```bash
cd lab3_dice
flutter pub get
flutter run
```
