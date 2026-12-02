# Lab 7: Destini

Ứng dụng truyện tương tác phân nhánh ("chọn lối đi") bằng tiếng Việt, sử dụng mô hình hướng đối tượng `Story` / `StoryBrain`, hình nền từ assets và widget `Visibility` để điều khiển nút bấm động.

## Tính năng chính
- Cốt truyện tương tác nhiều nhánh với 6 phân đoạn và 3 kết thúc khác nhau.
- Điều hướng câu chuyện thông qua chỉ số `nextStory1` và `nextStory2` trong từng đối tượng `Story`.
- Hình nền bầu trời đêm vũ trụ (`images/background.png`) kết hợp 2 nút chọn màu đỏ và xanh dương.
- Tự động ẩn nút chọn thứ 2 bằng widget `Visibility` khi đến kết thúc và chỉ hiển thị nút **Bắt đầu lại**.

## Cấu trúc mã nguồn
- `lib/story.dart`: lớp `Story` (`storyTitle`, `choice1`, `choice2`, `nextStory1`, `nextStory2`).
- `lib/story_brain.dart`: lớp `StoryBrain` quản lý dữ liệu `_storyData` và logic rẽ nhánh.
- `lib/main.dart`: giao diện `StoryPage` với `Container`, `SafeArea`, `Expanded`, `Visibility`, `TextButton`.

## Cách chạy
```bash
cd lab7_destini
flutter pub get
flutter run
```
