# AI Support Log

## Quy tắc

Nhật ký này chỉ ghi việc sử dụng AI thực tế. Không dùng AI để bịa quote, bịa hành vi tester hoặc viết thay đóng góp cá nhân/reflection.

## Các thao tác đã ghi nhận

| Người sử dụng | Công cụ | Mục đích | Kết quả AI tạo ra | Phần nhóm tự kiểm tra/chỉnh sửa/bác bỏ |
|---|---|---|---|---|
| Phạm Việt Hưng / trợ lý AI | Claude | Rà soát tài liệu ngày 17, xác định đủ 5 đầu vào, soạn checklist và cấu trúc repo ngày 19 | Checklist Giai đoạn 0, bộ khung repo và bản nháp Chặng 1–3 | Nhóm phải đối chiếu với tài liệu gốc; các lịch test, hành vi tester và kết luận chưa có dữ liệu đều giữ `TODO` |
| Phạm Việt Hưng | Claude | Tạo transcript fixture mô phỏng và đặc tả Critical Interaction cho Option C | Common Transcript Fixture, Action Queue và flow xử lý task thiếu owner/deadline | Hưng phải tự kiểm tra tính nhất quán với Hypothesis Problem; dữ liệu được đánh dấu synthetic và không dùng làm evidence người dùng thật |
| Chu Mai Hồng | Claude | Đối chiếu prototype Option B hiện có với cấu trúc báo cáo Option C và rà soát các phần hồ sơ còn thiếu | Bổ sung đặc tả cơ chế tra cứu/evidence, Critical Interaction, Human–AI Decision Table, link prototype và checklist Option B | Hồng phải tự review nội dung theo prototype; không điền dữ liệu tester, lịch test, quote, reflection hoặc kết luận validation; transcript/câu trả lời vẫn là synthetic/canned output |
| Phạm Việt Hưng | Antigravity (Gemini) | Kiểm thử chéo nội bộ 3 prototype A/B/C trên trình duyệt và hoàn thiện hồ sơ thiết kế/link | Báo cáo kiểm thử chéo `cross-test-notes.md`, cập nhật `TEAM.md`, `three-option-design-sheet.md` và `prototype-link.md` (giữ nguyên mã nguồn 3 file prototype) | Nhóm kiểm tra lại hồ sơ thiết kế và quyền truy cập GitHub Pages; tuyệt đối không dùng AI bịa đặt dữ liệu 3 phiên test thực tế với tester ngày 17 |

## Ghi chú liêm chính

- Các trích dẫn và hành vi người dùng phải lấy từ transcript/notes hoặc phiên test thực tế.
- Không dùng AI để viết thay phần đóng góp cá nhân.
- Mọi canned output hoặc dữ liệu synthetic dùng trong prototype phải được ghi rõ là mô phỏng.
