# AI Support Log

## Quy tắc

Nhật ký này chỉ ghi việc sử dụng AI thực tế. Không dùng AI để bịa quote, bịa hành vi tester hoặc viết thay đóng góp cá nhân/reflection.

## Các thao tác đã ghi nhận

| Người sử dụng | Công cụ | Mục đích | Kết quả AI tạo ra | Phần nhóm tự kiểm tra/chỉnh sửa/bác bỏ |
|---|---|---|---|---|
| Phạm Việt Hưng / trợ lý AI | Claude | Rà soát tài liệu ngày 17, xác định đủ 5 đầu vào, soạn checklist và cấu trúc repo ngày 19 | Checklist Giai đoạn 0, bộ khung repo và bản nháp Chặng 1–3 | Nhóm phải đối chiếu với tài liệu gốc; các lịch test, hành vi tester và kết luận chưa có dữ liệu đều giữ `TODO` |
| Phạm Việt Hưng | Claude | Tạo transcript fixture mô phỏng và đặc tả Critical Interaction cho Option C | Common Transcript Fixture, Action Queue và flow xử lý task thiếu owner/deadline | Hưng phải tự kiểm tra tính nhất quán với Hypothesis Problem; dữ liệu được đánh dấu synthetic và không dùng làm evidence người dùng thật |

## Ghi chú liêm chính

- Các trích dẫn và hành vi người dùng phải lấy từ transcript/notes hoặc phiên test thực tế.
- Không dùng AI để viết thay phần đóng góp cá nhân.
- Mọi canned output hoặc dữ liệu synthetic dùng trong prototype phải được ghi rõ là mô phỏng.
