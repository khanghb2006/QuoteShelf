# Ngày 5 — Sửa text và tag

## QS-09 (A) Màn sửa text

- **Cần có:** QS-07 (danh sách dòng đã chọn).
- **Tài liệu:** https://api.flutter.dev/flutter/material/TextField-class.html
- **Spec:**
  - Nhận `List<OcrLine>`; nối thành một đoạn text, hiển thị trong `TextField` nhiều dòng, sửa tự do.
  - Hàm `joinLines(List<String>)`: nối các dòng bằng khoảng trắng; nếu dòng kết thúc bằng `-` (gạch nối ngắt từ) thì bỏ `-` và nối liền; nếu dòng kết thúc bằng `.`, `!`, `?`, `:` thì xuống dòng mới (giữ đoạn).
  - Nút chuyển "Gộp thành 1 đoạn / Giữ ngắt dòng" (mặc định gộp).
  - Hiển thị ảnh gốc thu nhỏ phía trên (chạm để xem lớn) để đối chiếu khi sửa.
  - Nút "Tiếp" → QS-11. Text rỗng thì tắt nút.
- **Pipeline:** `OcrLine[]` → `joinLines` → `TextEditingController` → người dùng sửa → text cuối trả về.
- **Test (`test/editor/join_lines_test.dart`):**
  1. `["Học", "tập suốt đời"]` → `"Học tập suốt đời"`.
  2. `["bất-", "tận"]` → `"bấttận"`: quy ước là bỏ gạch cuối dòng và nối liền (kiểu ngắt từ của tiếng Anh). Tiếng Việt ít ngắt từ kiểu này, nên đây chỉ là mặc định đơn giản; người dùng sửa tay nếu sai.
  3. `["Xong rồi.", "Câu mới"]` → hai đoạn cách nhau xuống dòng.
  4. Danh sách rỗng → chuỗi rỗng.
- **Code tại:** `app/lib/features/editor/edit_text_page.dart`, `app/lib/features/editor/join_lines.dart`.
- **Report:** `report/QS-09.md`

## QS-10 (B) Tag

- **Cần có:** QS-02.
- **Tài liệu:** https://api.flutter.dev/flutter/material/ChoiceChip-class.html
- **Spec:**
  - Widget `TagPicker`: hiện tất cả tag có sẵn dưới dạng `FilterChip` (chọn nhiều); ô "Thêm tag mới" gõ Enter để tạo và tự chọn luôn.
  - Tên tag: cắt khoảng trắng đầu/cuối, không phân biệt hoa/thường khi kiểm trùng, rỗng thì bỏ qua.
  - Dùng lại được ở form lưu (QS-11), màn sửa (QS-16) và màn lọc (QS-12).
  - Tag gợi ý sẵn lần đầu mở app: "động lực", "tình yêu", "nghị luận".
- **Pipeline:** `watchTags()` → chips → onChanged(`Set<int>` tagIds) → cha gọi `setQuoteTags`.
- **Test:** unit test `addTag(" Động lực ")` rồi `addTag("động lực")` → chỉ 1 tag; widget test: gõ tag mới + Enter → chip xuất hiện và được chọn; chọn 2 chip → callback trả đúng 2 id.
- **Code tại:** `app/lib/features/library/tag_picker.dart`, `app/lib/db/database.dart` (thêm `watchTags`), `app/test/library/tag_picker_test.dart`.
- **Report:** `report/QS-10.md`
