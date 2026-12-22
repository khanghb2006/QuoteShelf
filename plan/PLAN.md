# PLAN TỔNG — Sổ Câu Hay (QuoteSnap), 2 tuần

Nguồn yêu cầu: [../draft.md](../draft.md). Nhóm: 2 người (**A** = luồng chụp/OCR/lưu, **B** = dữ liệu/thư viện/tìm kiếm). 10 ngày làm việc × 2 ticket (mỗi người 1 ticket/ngày) = **20 ticket, QS-01 … QS-20**.

## Mục tiêu cuối tuần 2
App Flutter chạy được trên Android (iOS nếu có máy Mac): chụp/chọn ảnh → OCR → mặc định lấy toàn bộ trang (chạm để bỏ/chọn dòng) → sửa text → gắn nguồn (có quét ISBN) và tag → lưu offline → tìm (kể cả không dấu), lọc, copy 1 chạm. Có xuất Markdown/CSV.

## Quyết định thiết kế (lười có chủ đích)
| Chủ đề | Quyết định | Lý do / khi nào nâng cấp |
|---|---|---|
| State | `StreamBuilder` + `setState`, không dùng lib state | App nhỏ. Nâng cấp Riverpod khi có >10 màn hình chia sẻ state |
| Điều hướng | `Navigator.push` có sẵn | Không cần go_router |
| Tìm kiếm | `LIKE` trên cột `text_no_accent`, **không dùng FTS5** (khác draft) | Vài nghìn câu vẫn tức thì. Nâng lên FTS5 khi >10k câu hoặc chậm |
| OCR | ML Kit on-device, 1 bước | Cloud Vision/LLM chỉ thêm khi QS-19 cho thấy sai nhiều |
| Công thức toán/hoá | Bỏ (đã chốt) | Chỉ lưu text |
| Chọn dòng | Mặc định chọn **tất cả**; chạm/quẹt để bỏ hoặc chọn lại | Đã chốt trong draft |

## Cắt khỏi 2 tuần này (làm sau)
Tạo ảnh trích dẫn, gợi ý tag bằng AI, đồng bộ đa thiết bị/tài khoản, widget "Câu hay mỗi ngày", xuất sang Notion, chụp nhiều trang gộp một ghi chú, cloud OCR dự phòng.

## Cấu trúc mã nguồn
```
d:\QuoteShelf\
  draft.md
  plan\PLAN.md, day-01.md … day-10.md
  report\QS-xx.md          ← viết sau khi xong mỗi ticket (mẫu: report\TEMPLATE.md)
  app\                     ← Flutter project
    pubspec.yaml
    lib\main.dart
    lib\core\vi_text.dart              (bỏ dấu tiếng Việt)
    lib\db\database.dart               (drift: bảng + truy vấn)
    lib\features\capture\              (chọn/chụp ảnh)
    lib\features\ocr\                  (ML Kit → danh sách dòng + bbox)
    lib\features\select\               (màn chọn dòng)
    lib\features\editor\               (sửa text + form nguồn/tag)
    lib\features\library\              (danh sách, chi tiết, sửa/xoá)
    lib\features\search\               (tìm + lọc)
    lib\features\books\                (ISBN + tra sách)
    lib\features\export\               (Markdown/CSV)
    test\                              (cùng tên file với lib)
    test_assets\                       (ảnh mẫu cho test OCR)
```

## Bảng ticket

| Ngày | A | B |
|---|---|---|
| [1](day-01.md) | QS-01 Khởi tạo project | QS-02 Database + truy vấn |
| [2](day-02.md) | QS-03 Chụp / chọn ảnh | QS-04 Danh sách + chi tiết câu |
| [3](day-03.md) | QS-05 OCR ra dòng + bbox | QS-06 Bỏ dấu + tìm kiếm (logic) |
| [4](day-04.md) | QS-07 Màn chọn dòng | QS-08 Màn tìm kiếm |
| [5](day-05.md) | QS-09 Màn sửa text | QS-10 Tag |
| [6](day-06.md) | QS-11 Form nguồn + lưu end-to-end | QS-12 Lọc theo tag/sách/tác giả |
| [7](day-07.md) | QS-13 Quét ISBN | QS-14 Tra sách theo ISBN |
| [8](day-08.md) | QS-15 Copy nhanh + chia sẻ | QS-16 Sửa/xoá câu, quản lý sách |
| [9](day-09.md) | QS-17 Cắt/nắn ảnh trước OCR | QS-18 Xuất Markdown/CSV |
| [10](day-10.md) | QS-19 Thử OCR ảnh thật, tinh chỉnh | QS-20 Build release + README |

## Phụ thuộc chính
QS-01 → mọi ticket. QS-02 → QS-04, 06, 10, 11. QS-03 → QS-05 → QS-07 → QS-09 → QS-11. QS-13 → QS-14 → vào form của QS-11. QS-17 chèn vào giữa QS-03 và QS-05 (gọi lại ở màn chụp).

## Quy trình mỗi ticket
1. Làm theo Spec/Pipeline trong file ngày.
2. Chạy phần **Test** của ticket; `flutter analyze` sạch.
3. Viết `report/QS-xx.md` theo [mẫu](../report/TEMPLATE.md) (làm gì, file đổi, quyết định, còn nợ).
4. Commit riêng: `QS-xx: <tên>`.

## Rủi ro
- OCR sai dấu tiếng Việt với ảnh mờ/font lạ → QS-19 gom 20 ảnh mẫu để đo tỉ lệ sai sớm; nếu >15% dòng sai thì mở ticket thêm cloud OCR.
- Tách câu khi ngắt dòng/ngắt trang → QS-09 chỉ gộp dòng đơn giản; người dùng sửa tay là đủ.
- ML Kit chỉ chạy Android/iOS thật, không chạy desktop/web → test bằng máy/emulator Android.
