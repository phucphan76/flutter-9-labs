# Lab 9: Clima (Weather App)

Ứng dụng xem thời tiết thực tế tích hợp **OpenWeatherMap API**, phân tích dữ liệu JSON và định vị GPS bằng thư viện `geolocator`.

## Tính năng chính
- Tự động lấy tọa độ GPS thiết bị bằng `geolocator` để tải thời tiết tại vị trí hiện tại (và có nút làm mới GPS trên thanh AppBar).
- Tìm kiếm thời tiết theo tên thành phố (ví dụ: `Hanoi`, `London`, `Tokyo`) qua thanh tìm kiếm và nút **Search**.
- Hiển thị đầy đủ: tên thành phố & mã quốc gia, giờ địa phương, biểu tượng thời tiết động theo mã thời tiết, mô tả, nhiệt độ hiện tại, nhiệt độ cảm nhận (`Feels like`), độ ẩm (`Humidity`), tốc độ gió (`Wind Speed`), nhiệt độ thấp nhất/cao nhất (`Min Temp` / `Max Temp`).
- Hiển thị hiệu ứng tải dữ liệu bằng `flutter_spinkit` và xử lý lỗi mạng / tên thành phố / API key thân thiện.

## Cấu trúc mã nguồn
- `lib/location.dart`: lớp `Location` xin quyền và lấy tọa độ GPS qua `geolocator`.
- `lib/networking.dart`: lớp `NetworkHelper` gửi HTTP request và giải mã JSON qua `http`.
- `lib/weather_model.dart`: lớp `WeatherData` & `WeatherModel` ánh xạ JSON, ánh xạ biểu tượng thời tiết và giờ địa phương.
- `lib/config/api_config.dart`: đọc `OWM_API_KEY` từ `--dart-define`.
- `lib/screens/weather_screen.dart`: giao diện chính `WeatherScreen`.

## Cấu hình API Key & Cách chạy
Lấy API key miễn phí tại [OpenWeatherMap](https://openweathermap.org/api) (xem file mẫu `.env.example`), sau đó chạy:

```bash
cd lab9_clima
flutter pub get
flutter run --dart-define=OWM_API_KEY=YOUR_OPENWEATHERMAP_API_KEY
```

Hoặc tạo file `api_key.json` (đã được `.gitignore` bỏ qua) với nội dung `{"OWM_API_KEY": "YOUR_KEY"}` rồi chạy:
```bash
flutter run --dart-define-from-file=api_key.json
```
