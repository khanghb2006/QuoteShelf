# Ngày 2 — Ảnh vào, dữ liệu ra

## QS-03 (A) Chụp / chọn ảnh

- **Cần có:** QS-01.
- **Tài liệu:** https://pub.dev/packages/image_picker
- **Spec:**
  - Nút "Chụp" và "Chọn từ thư viện" trên Home (FAB mở bottom sheet 2 lựa chọn).
  - Dùng `ImagePicker.pickImage(source, imageQuality: 90)`; trả về `File`/path hoặc `null` nếu huỷ.
  - Khai báo quyền camera trong `AndroidManifest.xml` và `Info.plist` (`NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription`).
  - Sau khi có ảnh: `Navigator.push` sang màn xem ảnh tạm (placeholder, QS-05 sẽ thay bằng OCR).
  - Từ chối quyền → SnackBar "Cần cấp quyền camera", không crash.
- **Pipeline:** Home → bottom sheet → `pickImage` → path → màn placeholder hiển thị `Image.file`.
- **Test:** thủ công trên máy thật: chụp OK; chọn thư viện OK; bấm huỷ quay lại Home không lỗi; tắt quyền camera hiện SnackBar. Widget test: bấm FAB thấy 2 lựa chọn.
- **Code tại:** `app/lib/features/capture/capture_sheet.dart`, `app/android/app/src/main/AndroidManifest.xml`, `app/ios/Runner/Info.plist`.
- **Report:** `report/QS-03.md`

## QS-04 (B) Danh sách và chi tiết câu

- **Cần có:** QS-02.
- **Tài liệu:** https://api.flutter.dev/flutter/widgets/StreamBuilder-class.html
- **Spec:**
  - Home hiển thị `ListView` từ `watchQuotes()`: mỗi dòng gồm text (tối đa 3 dòng), tên sách/tác giả nhỏ bên dưới.
  - Danh sách trống → chữ "Chưa có câu nào. Bấm + để chụp".
  - Chạm một dòng → màn chi tiết: text đầy đủ, nguồn, trang, ngày lưu.
  - Seed nút debug (chỉ `kDebugMode`) thêm 3 câu mẫu để dev xem giao diện.
- **Pipeline:** `StreamBuilder(stream: db.watchQuotes())` → `ListView.builder` → push `QuoteDetailPage(quoteId)`.
- **Test:** widget test với DB in-memory: DB rỗng thấy chữ trống; thêm 1 quote thấy 1 item; chạm item thấy màn chi tiết đúng text.
- **Code tại:** `app/lib/features/library/home_page.dart`, `app/lib/features/library/quote_detail_page.dart`, `app/test/library/home_page_test.dart`.
- **Report:** `report/QS-04.md`
