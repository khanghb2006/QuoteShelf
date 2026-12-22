# Ngày 8 — Dùng lại câu đã lưu

## QS-15 (A) Copy nhanh + chia sẻ

- **Cần có:** QS-04 (danh sách/chi tiết).
- **Tài liệu:** https://api.flutter.dev/flutter/services/Clipboard-class.html · https://pub.dev/packages/share_plus
- **Spec:**
  - Mỗi dòng ở danh sách có nút copy: **1 chạm** → copy nội dung, SnackBar "Đã chép".
  - Hàm `String formatQuote(Quote q, Book? b)`: `“text”` + xuống dòng + `— Tác giả, Tên sách, tr. N` (bỏ phần nào thiếu, không để dấu phẩy thừa).
  - Màn chi tiết có thêm 2 nút: "Chép kèm nguồn" (dùng `formatQuote`) và "Chia sẻ" (`Share.share`).
  - Nút copy ở danh sách chép **chỉ text**; kèm nguồn nằm ở màn chi tiết.
- **Pipeline:** tap → `Clipboard.setData` → SnackBar. Chia sẻ: `formatQuote` → `Share.share`.
- **Test (`test/share/format_quote_test.dart`):** đủ nguồn; thiếu trang; thiếu tác giả; không có sách → chỉ có text trong ngoặc kép; không có dấu `, ,` hay `—` treo. Widget test: bấm nút copy → `Clipboard` chứa đúng text (mock `SystemChannels.platform`).
- **Code tại:** `app/lib/features/share/format_quote.dart`, `app/lib/features/library/home_page.dart`, `app/lib/features/library/quote_detail_page.dart`.
- **Report:** `report/QS-15.md`

## QS-16 (B) Sửa / xoá câu, quản lý sách

- **Cần có:** QS-04, QS-10, QS-11 (form).
- **Tài liệu:** https://api.flutter.dev/flutter/material/Dismissible-class.html
- **Spec:**
  - Màn chi tiết có "Sửa": dùng lại form QS-11 ở chế độ sửa (đổi text, nguồn, tag) → `updateQuote` + `setQuoteTags`; `text_no_accent` cập nhật theo.
  - "Xoá" có hộp thoại xác nhận; xoá câu cũng xoá file ảnh đã copy. Có thể vuốt để xoá ở danh sách (kèm Hoàn tác 5 giây bằng SnackBar).
  - Màn "Sách": liệt kê sách + số câu; đổi tên/tác giả sách (cập nhật mọi câu thuộc sách); xoá sách chỉ cho phép khi sách không còn câu nào (nếu còn, thông báo lý do).
- **Pipeline:** chi tiết → Sửa → form (prefill) → `updateQuote`. Xoá → confirm → `deleteQuote` + xoá file.
- **Test:** unit: sửa text → tìm bằng từ mới ra, từ cũ không ra; xoá quote → tag/liên kết mất, tag vẫn còn; đổi tên sách → các câu hiện tên mới; xoá sách còn câu → bị từ chối. Widget: vuốt xoá rồi bấm Hoàn tác → câu quay lại.
- **Code tại:** `app/lib/features/library/books_page.dart`, `app/lib/features/editor/save_form_page.dart`, `app/lib/db/database.dart`, `app/test/library/edit_delete_test.dart`.
- **Report:** `report/QS-16.md`
