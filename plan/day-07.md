# Ngày 7 — ISBN

## QS-13 (A) Quét mã vạch ISBN

- **Cần có:** QS-11 (form có nút Quét ISBN), quyền camera từ QS-03.
- **Tài liệu:** https://pub.dev/packages/google_mlkit_barcode_scanning · https://pub.dev/packages/camera
- **Spec:**
  - Màn quét: xem trước camera, nhận diện EAN-13 (sách bắt đầu `978`/`979`). Lấy kết quả đầu tiên hợp lệ rồi tự đóng, trả chuỗi ISBN.
  - Hàm `bool isValidIsbn13(String)` kiểm tra checksum; mã sai thì bỏ qua và quét tiếp.
  - Có ô nhập tay ISBN dự phòng (khi mã vạch hỏng).
  - Trả ISBN về form QS-11; QS-14 sẽ dùng để tự điền.
- **Pipeline:** `CameraController` stream → `BarcodeScanner(formats: [ean13])` → lọc `isValidIsbn13` → `Navigator.pop(isbn)`.
- **Test (`test/books/isbn_test.dart`):** `9780306406157` hợp lệ; đổi 1 chữ số → không hợp lệ; chuỗi 12 số → không hợp lệ; chuỗi có chữ → không hợp lệ. Thủ công: quét mã vạch sau bìa một cuốn sách thật.
- **Code tại:** `app/lib/features/books/scan_isbn_page.dart`, `app/lib/features/books/isbn.dart`.
- **Report:** `report/QS-13.md`

## QS-14 (B) Tra sách theo ISBN

- **Cần có:** QS-02 (bảng `books`), mạng.
- **Tài liệu:** https://openlibrary.org/dev/docs/api/books (ví dụ `https://openlibrary.org/api/books?bibkeys=ISBN:9780306406157&format=json&jscmd=data`) · https://developers.google.com/books/docs/v1/using (`https://www.googleapis.com/books/v1/volumes?q=isbn:...`)
- **Spec:**
  - `Future<BookInfo?> lookupIsbn(String isbn)`: thử Open Library trước, nếu rỗng thử Google Books; trả `BookInfo{title, author, coverUrl}` hoặc `null`.
  - Timeout 8 giây; mất mạng/lỗi → `null` (không throw ra UI). Form hiện "Không tìm thấy, bạn nhập tay nhé".
  - Cache theo ISBN: nếu `books` đã có ISBN đó thì dùng luôn, không gọi mạng.
  - Form QS-11: sau khi có ISBN → gọi `lookupIsbn` → tự điền tên sách + tác giả (người dùng vẫn sửa được).
  - Chỉ gửi ISBN lên mạng, không gửi dữ liệu nào khác của người dùng.
- **Pipeline:** ISBN → kiểm cache DB → HTTP Open Library → fallback Google Books → `BookInfo` → điền form.
- **Test (`test/books/lookup_test.dart`, dùng `http` `MockClient`):** Open Library trả dữ liệu → đúng title/author; Open Library rỗng + Google có → lấy của Google; cả hai rỗng → `null`; timeout/HTTP 500 → `null`; ISBN đã có trong DB → không gọi HTTP (đếm số request = 0).
- **Code tại:** `app/lib/features/books/lookup.dart`, `app/lib/features/editor/save_form_page.dart` (nối vào), `app/test/books/lookup_test.dart`.
- **Report:** `report/QS-14.md`
