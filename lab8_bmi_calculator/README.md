# Lab 8: BMI Calculator

Ứng dụng tính chỉ số khối cơ thể (BMI) được tổ chức mã nguồn theo kiến trúc module hóa rõ ràng, thiết kế giao diện Dark Theme hiện đại, nhiều thành phần tái sử dụng và điều hướng giữa 2 màn hình.

## Tính năng chính
- Chọn giới tính (**MALE** / **FEMALE**) với hiệu ứng đổi màu thẻ đang chọn.
- Điều chỉnh chiều cao bằng `Slider` (120 – 220 cm) tùy biến với `SliderTheme`.
- Tăng/giảm cân nặng (**WEIGHT**) và tuổi (**AGE**) bằng các nút tròn `RoundIconButton`.
- Tính chỉ số theo công thức `BMI = weight / (height / 100)^2`, phân loại sức khỏe (**UNDERWEIGHT** / **NORMAL** / **OVERWEIGHT**) và đưa ra lời khuyên tại màn hình `ResultsPage`.
- Điều hướng bằng `Navigator.push()` khi nhấn **CALCULATE** và `Navigator.pop()` khi nhấn **RE-CALCULATE**.

## Cấu trúc mã nguồn
- `lib/constants.dart`: bảng màu và `TextStyle` dùng chung.
- `lib/calculator_brain.dart`: lớp `CalculatorBrain` tính toán BMI và phân loại kết quả.
- `lib/components/`: các widget tái sử dụng (`ReuseableCard`, `IconContent`, `RoundIconButton`, `BottomButton`).
- `lib/screens/`: màn hình nhập liệu (`InputPage`) và màn hình kết quả (`ResultsPage`).

## Cách chạy
```bash
cd lab8_bmi_calculator
flutter pub get
flutter run
```
