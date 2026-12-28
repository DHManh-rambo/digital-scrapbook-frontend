# digital-scrapbook-frontend

Ứng dụng Flutter của Digital Scrapbook, tổ chức theo MVVM, chia theo feature.

Backend: https://github.com/DHManh-rambo/digital-scrapbook-backend

## Yêu cầu
- Flutter 3.50.1 (Dart 3.14.0)
- Android Studio và máy ảo Android, hoặc Chrome
- Backend đang chạy tại cổng 3000 (xem README của repo backend)

## Cách chạy
```bash
git clone https://github.com/DHManh-rambo/digital-scrapbook-frontend.git
cd digital-scrapbook-frontend
flutter pub get
flutter devices
flutter run -d chrome          # chạy trên Chrome
flutter run -d emulator-5554   # chạy trên máy ảo (thay đúng id)
```

Khi chạy thành công, màn hình hiện "Đã kết nối tới backend thành công".

## Địa chỉ API
Cấu hình tại `lib/core/config/api_config.dart`:
- Chrome: `http://localhost:3000`
- Máy ảo Android: `http://10.0.2.2:3000`
