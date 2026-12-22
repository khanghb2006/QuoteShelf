# Ngày 10 — Thử thật và đóng gói

## QS-19 (A) Thử OCR ảnh thật, tinh chỉnh

- **Cần có:** QS-05, QS-07, QS-09, QS-17; **20 ảnh mẫu** (sách in, báo, biển hiệu; sáng/tối; nghiêng; ảnh mờ) bỏ vào `app/test_assets/real/`.
- **Tài liệu:** https://developers.google.com/ml-kit/vision/text-recognition/v2 (giới hạn); [PLAN.md](PLAN.md) phần Rủi ro.
- **Spec:**
  - Với mỗi ảnh, ghi lại câu đúng (ground truth) vào `test_assets/real/expected.txt` (mỗi ảnh một dòng, chỉ cần 1-2 câu chính).
  - Script `integration_test/ocr_accuracy_test.dart` chạy OCR cả 20 ảnh, in tỉ lệ ký tự sai (so ground truth sau khi chuẩn hoá khoảng trắng) và tỉ lệ ảnh đọc đúng hoàn toàn.
  - Chỉnh những gì rẻ: thứ tự dòng khi có 2 cột, bỏ dòng quá ngắn/nhiễu (<2 ký tự) khỏi danh sách chọn.
  - **Ngưỡng quyết định:** nếu >15% ảnh sai nặng, ghi vào report đề xuất mở ticket cloud OCR; **không** tự làm trong ticket này.
- **Pipeline:** ảnh → OCR → so ground truth → bảng kết quả → vá lỗi rẻ → chạy lại.
- **Test:** chính script trên; kết quả (bảng 20 dòng) dán vào report.
- **Code tại:** `app/integration_test/ocr_accuracy_test.dart`, `app/test_assets/real/`, `app/lib/features/ocr/ocr_service.dart`.
- **Report:** `report/QS-19.md`

## QS-20 (B) Build release + README

- **Cần có:** tất cả ticket trước xong; QS-19 không nhất thiết xong.
- **Tài liệu:** https://docs.flutter.dev/deployment/android · https://pub.dev/packages/flutter_launcher_icons
- **Spec:**
  - Tên app "Sổ Câu Hay", icon (có thể dùng icon đơn giản, chữ cái đầu), `applicationId` cuối cùng.
  - Tạo keystore, cấu hình ký (`key.properties` **không commit**, thêm vào `.gitignore`).
  - `flutter build apk --release` ra APK cài được trên máy thật.
  - `README.md` ở gốc: cách chạy, cách test, cấu trúc thư mục, danh sách tính năng đã có / chưa có (khớp phần "Cắt khỏi 2 tuần" ở PLAN).
  - Smoke test checklist (trong README): cài APK → chụp → lưu → tìm không dấu → copy → xuất CSV, đánh dấu từng bước đã chạy trên máy thật.
- **Pipeline:** icon + tên → keystore → build release → cài thử → chạy checklist.
- **Test:** `flutter test` toàn bộ pass; `flutter analyze` sạch; APK release cài và chạy checklist 6 bước không crash; kiểm tra `key.properties` và `*.jks` không có trong `git status`.
- **Code tại:** `app/android/app/build.gradle`, `app/android/key.properties` (local), `.gitignore`, `README.md`.
- **Report:** `report/QS-20.md`
