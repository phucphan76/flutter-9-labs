# Lab 2: MiCard

Ứng dụng danh thiếp kỹ thuật số (Digital Business Card) viết bằng Flutter, giúp làm quen với bố cục `Column`, quản lý hình ảnh đại diện, font chữ tùy chỉnh và các thành phần thẻ thông tin liên lạc.

## Tính năng chính
- Hiển thị ảnh đại diện dạng tròn từ `images/avatar.png`.
- Hiển thị tên (**Thanh Phuc**) với font tùy chỉnh (`DisplayItalic`) và chức danh (**FLUTTER DEVELOPER**) với font `SansApp` khai báo trong `pubspec.yaml`.
- Hiển thị số điện thoại và email liên hệ bằng các thẻ `Card` kết hợp `ListTile`.

## Các thành phần Flutter sử dụng
- `MaterialApp`, `Scaffold`, `SafeArea`, `Column`, `ClipOval`, `Image.asset`, `Divider`, `Card`, `ListTile`, `Icon`, `Text`.

## Cách chạy
```bash
cd lab2_mi_card
flutter pub get
flutter run
```
