# Ngày 1 — Nền móng

## QS-01 (A) Khởi tạo project Flutter

- **Cần có:** Flutter SDK ≥ 3.22, Android Studio/emulator hoặc máy Android thật.
- **Tài liệu:** https://docs.flutter.dev/get-started/install
- **Spec:**
  - Tạo project `app/` (`flutter create --org com.quoteshelf --platforms android,ios app`).
  - Thêm dependency: `drift`, `drift_flutter`, `path_provider`, `image_picker`, `google_mlkit_text_recognition`, `google_mlkit_barcode_scanning`, `http`, `share_plus`; dev: `drift_dev`, `build_runner`.
  - `minSdkVersion 21` (ML Kit yêu cầu). Tạo sẵn các thư mục theo [PLAN.md](PLAN.md).
  - `main.dart`: `MaterialApp` + màn Home rỗng có chữ "Sổ Câu Hay".
- **Pipeline:** `flutter create` → sửa `pubspec.yaml` → `flutter pub get` → sửa `android/app/build.gradle` (minSdk) → chạy emulator.
- **Test:** `flutter analyze` không lỗi; `flutter run` hiện màn Home; `flutter test` (widget test mặc định: tìm thấy text "Sổ Câu Hay") pass.
- **Code tại:** `app/pubspec.yaml`, `app/lib/main.dart`, `app/android/app/build.gradle`.
- **Report:** `report/QS-01.md`

## QS-02 (B) Database và truy vấn

- **Cần có:** QS-01 xong (pubspec có drift). Có thể bắt đầu song song bằng cách tự thêm drift.
- **Tài liệu:** https://drift.simonbinder.eu/setup/ · https://drift.simonbinder.eu/dart_api/select/
- **Spec:** bảng
  - `books(id, title, author, isbn?, cover_url?)`
  - `quotes(id, text, text_no_accent, book_id? FK, page?, image_path?, created_at)`
  - `tags(id, name UNIQUE)`
  - `quote_tags(quote_id, tag_id)` PK ghép, xoá cascade theo `quote_id`.
  - Hàm: `addQuote`, `updateQuote`, `deleteQuote`, `watchQuotes()` (Stream, mới nhất trước), `upsertBook`, `addTag`, `setQuoteTags(quoteId, tagIds)`.
  - `text_no_accent` do QS-06 điền; ở ticket này nhận giá trị truyền vào.
- **Pipeline:** viết `database.dart` → `dart run build_runner build` → test bằng DB in-memory.
- **Test (`test/db/database_test.dart`, `NativeDatabase.memory()`):**
  1. Thêm quote → `watchQuotes` phát ra đúng 1 phần tử.
  2. `setQuoteTags` hai lần với tập khác nhau → chỉ còn tập sau.
  3. Xoá quote → `quote_tags` của nó cũng mất.
  4. `addTag('A')` hai lần → không tạo trùng.
- **Code tại:** `app/lib/db/database.dart` (+ file sinh `.g.dart`), `app/test/db/database_test.dart`.
- **Report:** `report/QS-02.md`
