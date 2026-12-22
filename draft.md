# Sổ Câu Hay (QuoteSnap) — Draft

## Mô tả

App mobile giúp lưu lại những câu hay từ sách, báo, biển hiệu… chỉ bằng cách chụp ảnh. Người dùng chọn đúng câu mình thích. App chuyển câu đó sang text, lưu kèm nguồn và gắn tag, sau này tìm lại và dùng khi viết bài.

**Vấn đề:** Chụp ảnh câu hay xong, lúc cần dùng lại phải nhìn ảnh gõ lại từng chữ. Ảnh lẫn trong thư viện nên khó tìm.

**Người dùng:** Học sinh, sinh viên viết văn, người hay đọc sách, người làm nội dung.

## Tính năng

### MVP

1. **Chụp và nhận dạng chữ (OCR):** Chụp ảnh mới hoặc chọn ảnh có sẵn. Hỗ trợ tốt tiếng Việt có dấu.
2. **Chọn phần cần lấy:** Mặc định lấy toàn bộ trang. Ai chỉ cần một phần thì quẹt hoặc chạm vào các dòng trên ảnh để bỏ chọn / chọn lại, chỉ lấy phần đã chọn.
3. **Sửa text:** Chỉnh lại chữ nếu OCR đọc sai.
4. **Lưu kèm nguồn:** Tên sách, tác giả, số trang. Có thể quét mã vạch ISBN để tự điền thông tin sách.
5. **Gắn tag và phân loại:** Theo chủ đề (động lực, tình yêu, nghị luận…) hoặc theo sách.
6. **Tìm kiếm:** Tìm theo từ khoá, kể cả gõ không dấu. Lọc được theo tag, sách, tác giả.
7. **Sao chép nhanh:** Bấm một lần để copy câu, dán vào bất kỳ đâu.

### Mở rộng

- **Tạo ảnh trích dẫn:** Chọn mẫu nền và font, xuất ảnh để đăng mạng xã hội.
- **Gợi ý tag tự động** bằng AI dựa trên nội dung câu.
- **Đồng bộ nhiều thiết bị** qua tài khoản.
- **Widget "Câu hay mỗi ngày"** trên màn hình chính.
- **Xuất dữ liệu** ra Markdown, CSV hoặc Notion.

## Công nghệ

| Phần | Công cụ |
|---|---|
| App mobile | Flutter (một code chạy cả Android và iOS) |
| OCR | Google ML Kit Text Recognition (chạy trên máy, miễn phí). Dự phòng khi ảnh khó đọc: Google Cloud Vision API hoặc một mô hình AI đọc ảnh |
| Chọn dòng trên ảnh | Dùng khung toạ độ (bounding box) của từng dòng mà ML Kit trả về để vẽ vùng chạm |
| Quét ISBN | ML Kit Barcode Scanning + Google Books API / Open Library API |
| Lưu dữ liệu offline | SQLite (gói `drift` hoặc `sqflite`), tìm kiếm bằng FTS5 kèm cột text đã bỏ dấu |
| Tài khoản và đồng bộ | Supabase (Auth + Postgres + Storage) hoặc Firebase |
| Tạo ảnh trích dẫn | Flutter `RepaintBoundary` → PNG, chia sẻ bằng `share_plus` |
| Gợi ý tag (mở rộng) | API của một mô hình ngôn ngữ (LLM) |

## Luồng chính

Chụp ảnh → OCR → chọn dòng → sửa text → thêm nguồn và tag → lưu → tìm kiếm và copy khi cần.

## Rủi ro cần lưu ý

- OCR có thể đọc sai dấu tiếng Việt, nhất là ảnh mờ hoặc font lạ. Cần thử sớm với nhiều loại sách khác nhau.
- Tách câu khi đoạn văn bị ngắt dòng hoặc ngắt giữa hai trang.
