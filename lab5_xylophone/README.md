# Lab 5: Xylophone

Ứng dụng mô phỏng đàn Xylophone 7 phím màu sắc với âm thanh nốt nhạc thật (Đồ - Rê - Mi - Fa - Sol - La - Si), sử dụng thư viện `audioplayers`.

## Tính năng chính
- 7 phím đàn trải đều toàn màn hình theo chiều dọc với 7 màu sắc nổi bật (đỏ, cam, vàng, xanh lá, xanh ngọc, xanh dương, tím).
- Phát file âm thanh `assets/note1.wav` – `assets/note7.wav` tương ứng với từng phím bằng `audioplayers` (chế độ `PlayerMode.lowLatency` cho độ trễ thấp).
- Hiệu ứng phản hồi thu phóng (`AnimatedScale`) và đổi sắc độ nhẹ khi chạm từng phím.

## Các thành phần Flutter sử dụng
- `StatefulWidget`, `Scaffold`, `SafeArea`, `Column`, `Expanded`, `TextButton`, `AnimatedScale`, `audioplayers`.

## Cách chạy
```bash
cd lab5_xylophone
flutter pub get
flutter run
```
