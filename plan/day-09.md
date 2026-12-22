# Ngày 9 — Chất lượng ảnh và xuất dữ liệu

## QS-17 (A) Cắt / nắn thẳng ảnh trước khi OCR

- **Cần có:** QS-03, QS-05.
- **Tài liệu:** https://pub.dev/packages/google_mlkit_document_scanner · https://developers.google.com/ml-kit/vision/doc-scanner
- **Spec:**
  - Thay bước chụp bằng Document Scanner của ML Kit (tự dò cạnh giấy, nắn thẳng, cắt). Chỉ có trên Android: iOS giữ luồng `image_picker` cũ.
  - Chọn ảnh từ thư viện: không qua scanner (giữ nguyên QS-03), nhưng có nút "Cắt ảnh" tuỳ chọn nếu thấy cần. Nếu tốn công, bỏ nút này và ghi vào report.
  - Scanner huỷ/lỗi → quay về Home, không crash.
  - So sánh trước/sau: chạy OCR trên cùng 3 ảnh chụp nghiêng, ghi số dòng đọc đúng vào report.
- **Pipeline:** nút Chụp (Android) → `DocumentScanner` → path ảnh đã nắn → OCR (QS-05) → chọn dòng (QS-07).
- **Test:** thủ công trên máy Android: chụp 3 tờ giấy nghiêng → OCR đọc được nhiều dòng đúng hơn không dùng scanner (ghi bảng vào report); huỷ giữa chừng không lỗi. Unit: hàm chọn nguồn theo `Platform` (Android → scanner, iOS → picker).
- **Code tại:** `app/lib/features/capture/capture_sheet.dart`, `app/lib/features/capture/scanner.dart`.
- **Report:** `report/QS-17.md`

## QS-18 (B) Xuất Markdown / CSV

- **Cần có:** QS-02, QS-12 (lấy theo bộ lọc hiện tại).
- **Tài liệu:** https://pub.dev/packages/share_plus (chia sẻ file) · RFC 4180 (CSV) https://www.rfc-editor.org/rfc/rfc4180
- **Spec:**
  - Menu ở Home: "Xuất" → chọn Markdown hoặc CSV → xuất **các câu đang hiện** (theo bộ lọc/tìm kiếm).
  - Markdown: mỗi câu `> text` + dòng `— Tác giả, Sách, tr. N` + `Tags: #a #b`, ngăn cách bằng dòng trống.
  - CSV: cột `text,book,author,page,tags,created_at`, dấu phẩy/ngoặc kép/xuống dòng trong text được escape đúng RFC 4180; UTF-8 có BOM để Excel đọc đúng tiếng Việt.
  - Ghi vào file tạm rồi `Share.shareXFiles`.
  - Hàm `String toMarkdown(List<Row>)` và `String toCsv(List<Row>)` thuần, dễ test.
- **Pipeline:** danh sách hiện tại → `toMarkdown`/`toCsv` → file tạm → chia sẻ.
- **Test (`test/export/export_test.dart`):** câu có dấu phẩy, ngoặc kép, xuống dòng → CSV parse lại bằng `csv` package ra đúng giá trị gốc; thiếu sách/tag → không có dòng rác; Markdown với 2 câu có đúng 2 khối; danh sách rỗng → thông báo "Không có gì để xuất", không tạo file.
- **Code tại:** `app/lib/features/export/export.dart`, `app/test/export/export_test.dart`.
- **Report:** `report/QS-18.md`
