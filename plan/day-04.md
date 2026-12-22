# Ngày 4 — Chọn dòng và tìm kiếm

## QS-07 (A) Màn chọn dòng trên ảnh

- **Cần có:** QS-05 (`OcrLine` + bbox).
- **Tài liệu:** https://api.flutter.dev/flutter/widgets/CustomPaint-class.html · https://api.flutter.dev/flutter/widgets/GestureDetector-class.html
- **Spec:**
  - Hiển thị ảnh vừa khung (`BoxFit.contain`), vẽ lớp phủ mỗi dòng một hình chữ nhật bằng `CustomPaint`.
  - **Mặc định tất cả dòng được chọn** (nền xanh trong suốt). Chạm một dòng → bật/tắt.
  - Quẹt ngón tay qua nhiều dòng → bật/tắt hàng loạt theo trạng thái dòng đầu tiên chạm.
  - Nút "Chọn tất cả / Bỏ hết". Nút "Tiếp" bị tắt khi không có dòng nào được chọn.
  - Hàm quy đổi toạ độ ảnh → màn hình tách riêng, có test (scale + offset do `contain`).
  - Kết quả: `List<OcrLine>` đã chọn, giữ thứ tự → chuyển sang QS-09.
- **Pipeline:** `OcrLine[]` → `selected: Set<int>` mặc định = tất cả → tap/drag → hit-test bbox → "Tiếp" trả `selected` theo thứ tự.
- **Test:** unit test `imageRectToScreen` (ảnh 1000×2000 trong khung 500×500 → tỉ lệ & offset đúng); unit test hit-test điểm trong/ngoài bbox; widget test: mở màn với 3 dòng → cả 3 được chọn → chạm dòng 2 → "Tiếp" trả 2 dòng (1 và 3).
- **Code tại:** `app/lib/features/select/select_page.dart`, `app/lib/features/select/geometry.dart`, `app/test/select/geometry_test.dart`.
- **Report:** `report/QS-07.md`

## QS-08 (B) Màn tìm kiếm

- **Cần có:** QS-06, QS-04.
- **Tài liệu:** https://api.flutter.dev/flutter/material/SearchBar-class.html
- **Spec:**
  - Ô tìm kiếm ở đầu Home. Gõ → danh sách thu gọn thành kết quả `searchQuotes` (debounce 250 ms). Xoá ô → về danh sách đầy đủ.
  - Gõ không dấu vẫn ra câu có dấu.
  - Không có kết quả → "Không tìm thấy câu nào".
  - Đoạn khớp được tô đậm không bắt buộc (bỏ qua, YAGNI).
- **Pipeline:** `TextField` → `Timer` debounce → đổi stream truyền vào `StreamBuilder` (`q.isEmpty ? watchQuotes : searchQuotes(q)`).
- **Test:** widget test với DB in-memory có 3 câu: gõ `"nghi luan"` còn 1 câu; gõ `"zzz"` hiện "Không tìm thấy"; xoá ô quay lại 3 câu.
- **Code tại:** `app/lib/features/search/search_bar.dart` (nhúng vào `home_page.dart`), `app/test/search/search_bar_test.dart`.
- **Report:** `report/QS-08.md`
