# Ngày 6 — Lưu end-to-end và lọc

## QS-11 (A) Form nguồn + lưu trọn luồng

- **Cần có:** QS-09, QS-10 (TagPicker), QS-02 (DB), QS-06 (`removeAccents` trong `addQuote`).
- **Tài liệu:** https://docs.flutter.dev/cookbook/forms/validation
- **Spec:**
  - Form: tên sách (gợi ý tự động từ sách đã lưu), tác giả, số trang, `TagPicker`. Tất cả không bắt buộc (cho phép lưu câu không rõ nguồn).
  - Nút "Lưu": `upsertBook` (nếu có tên sách; trùng tên + tác giả thì dùng lại sách cũ) → `addQuote` → `setQuoteTags` → copy ảnh gốc vào thư mục app (`image_path`) → về Home và hiện SnackBar "Đã lưu".
  - Chỗ để nút "Quét ISBN" (QS-13) — hiện đặt nút tắt, chưa làm.
  - **Đây là ticket nối toàn luồng:** Chụp → OCR → Chọn → Sửa → Form → Lưu → thấy ở Home.
- **Pipeline:** text + ảnh + form → transaction DB (book, quote, tags) → pop về Home.
- **Test:** integration test chạy cả luồng với ảnh mẫu `test_assets/sample_vi_1.jpg` (bỏ qua bước camera, đưa path thẳng): sau khi lưu, Home có đúng 1 câu, đúng tên sách; lưu 2 câu cùng sách → `books` chỉ 1 dòng. Unit test: lỗi giữa chừng (giả lập throw) → không có quote nửa vời (transaction rollback).
- **Code tại:** `app/lib/features/editor/save_form_page.dart`, `app/lib/db/database.dart` (hàm `saveQuote` dạng transaction), `app/integration_test/full_flow_test.dart`.
- **Report:** `report/QS-11.md`

## QS-12 (B) Lọc theo tag / sách / tác giả

- **Cần có:** QS-08, QS-10.
- **Tài liệu:** https://api.flutter.dev/flutter/material/ChoiceChip-class.html
- **Spec:**
  - Nút "Lọc" cạnh ô tìm kiếm mở bottom sheet: chọn nhiều tag (AND), chọn 1 sách, chọn 1 tác giả. Nút "Xoá lọc".
  - Lọc kết hợp được với từ khoá tìm kiếm.
  - Hàm `searchQuotes({String q = '', Set<int> tagIds = const {}, int? bookId, String? author})`.
  - Hiện số bộ lọc đang bật trên nút ("Lọc (2)").
- **Pipeline:** filter state ở Home → truyền xuống `searchQuotes` → Stream.
- **Test (`test/db/filter_test.dart`):** dữ liệu 4 câu, 2 sách, 3 tag. Lọc tag A → đúng tập; tag A + B (AND) → giao; lọc sách; lọc tác giả; tag + từ khoá cùng lúc; bộ lọc không có kết quả → danh sách rỗng.
- **Code tại:** `app/lib/features/search/filter_sheet.dart`, `app/lib/db/database.dart`, `app/test/db/filter_test.dart`.
- **Report:** `report/QS-12.md`
