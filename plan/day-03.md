# Ngày 3 — OCR và tiếng Việt

## QS-05 (A) OCR ra danh sách dòng + bbox

- **Cần có:** QS-03 (có file ảnh).
- **Tài liệu:** https://pub.dev/packages/google_mlkit_text_recognition · https://developers.google.com/ml-kit/vision/text-recognition/v2
- **Spec:**
  - Hàm `Future<List<OcrLine>> recognize(String path)`; `OcrLine{ String text; Rect box; }`.
  - Dùng `TextRecognizer(script: TextRecognitionScript.latin)` (latin đọc được dấu tiếng Việt). Duyệt `blocks → lines`, giữ thứ tự từ trên xuống dưới, trái sang phải.
  - `box` là toạ độ theo pixel ảnh gốc (QS-07 sẽ quy đổi sang màn hình).
  - Gọi `recognizer.close()` sau khi xong.
  - Ảnh không có chữ → trả danh sách rỗng; màn placeholder hiện "Không thấy chữ trong ảnh".
- **Pipeline:** path → `InputImage.fromFilePath` → `processImage` → map sang `OcrLine` → sort.
- **Test:** `test_assets/sample_vi_1.jpg` (một trang sách tiếng Việt, dev tự chụp). Integration test trên máy thật/emulator: kết quả có ≥ 1 dòng, và chứa một từ có dấu đã biết trước (ví dụ "nghị luận"). Unit test phần sort/map bằng dữ liệu giả.
- **Code tại:** `app/lib/features/ocr/ocr_service.dart`, `app/test_assets/`, `app/integration_test/ocr_test.dart`.
- **Report:** `report/QS-05.md`

## QS-06 (B) Bỏ dấu tiếng Việt + logic tìm kiếm

- **Cần có:** QS-02.
- **Tài liệu:** https://en.wikipedia.org/wiki/Vietnamese_alphabet (bảng dấu); không cần thư viện, dùng bảng ánh xạ ký tự.
- **Spec:**
  - `String removeAccents(String s)`: chuyển thường, bỏ dấu, `đ→d`. Ví dụ `"Nghị luận Đời"` → `"nghi luan doi"`.
  - Không phụ thuộc gói ngoài (bảng ánh xạ cho `àáảãạ…`, tránh lỗi NFC/NFD bằng cách xử lý cả hai dạng).
  - DB: `addQuote/updateQuote` luôn tự điền `text_no_accent = removeAccents(text)`.
  - Truy vấn: `searchQuotes(String q)`: cắt `q` theo khoảng trắng, mỗi từ đã `removeAccents` phải khớp `LIKE '%từ%'` (AND) trên `text_no_accent`, `author`, `title`.
  - Escape `%` và `_` trong từ khoá.
  - `// ponytail: LIKE quét toàn bảng, đổi sang FTS5 nếu >10k câu`.
- **Pipeline:** query → tách từ → bỏ dấu → build `where` bằng drift → Stream kết quả.
- **Test (`test/core/vi_text_test.dart`, `test/db/search_test.dart`):**
  1. `removeAccents("Đường đi ĐẾN")` = `"duong di den"`.
  2. Chuỗi dạng NFD (dấu rời) cho cùng kết quả như NFC.
  3. Lưu "Nghị luận xã hội" → tìm `"nghi luan"` ra, tìm `"nghị"` ra, tìm `"xyz"` không ra.
  4. Tìm `"100%"` không làm hỏng truy vấn.
- **Code tại:** `app/lib/core/vi_text.dart`, `app/lib/db/database.dart`.
- **Report:** `report/QS-06.md`
