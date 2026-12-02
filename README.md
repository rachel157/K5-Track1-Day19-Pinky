# K5 Track 1 — Lab ngày 19 — Pinky

## Trạng thái

- Giai đoạn 0: Hoàn tất.
- Giai đoạn 1 — Chặng 1 (Khoá giả thuyết): Hoàn tất, xem `change_1_khoa_gia_thuyet.md`.
- Chặng 2–6: Chưa hoàn tất.

Các mục chưa có dữ liệu kiểm thử thực tế được đánh dấu `TODO` và không được xem là kết luận.

## 1. Case của nhóm

**Case 6 — Meeting notes: Biên bản và chia việc tự động.**

Nhóm tiếp tục đúng case đã chọn ở ngày 17.

## 2. Hypothesis Problem

> Với người chủ trì hoặc người chịu trách nhiệm tổng hợp sau các cuộc họp online có nhiều quyết định và đầu việc, việc chuyển nội dung cuộc họp thành danh sách hành động rõ ràng là khó và tốn thời gian vì thông tin được nói rải rác và phải ghi chép thủ công; điều này có thể khiến biên bản thiếu hoặc sai, thành viên không rõ trách nhiệm và một số việc bị chậm hoặc bỏ sót.

**Bằng chứng kế thừa:**

- Một đầu việc không rõ owner khiến các thành viên đều nghĩ người khác sẽ làm; nhóm phải lục lại tin nhắn và hỏi người tham dự.
- Ghi chú cá nhân, xem recording và nhắc deadline thủ công dễ thất bại khi người phụ trách quá tải.
- Người dùng gặp khó ở cả capture, retrieval và follow-through.

**Ẩn số cần kiểm chứng ngày 19:**

- Người dùng cần hỗ trợ nhất ở capture, retrieval hay follow-through?
- Họ có tin kết quả AI trích xuất owner/deadline không?
- Họ muốn AI tự động đến mức nào và cần kiểm soát ở bước nào?
- Minh chứng từ transcript/recording có giúp phát hiện lỗi không?

## 3. Three Solution Options

Option C đã được Phạm Việt Hưng thiết kế và dựng prototype. Option B đã có prototype local do Chu Mai Hồng phụ trách; Option A vẫn chờ thành viên phụ trách bổ sung.

- Option A: `TODO — thành viên phụ trách bổ sung.`
- Option B — Resolution Workspace: người dùng tra cứu transcript bằng câu hỏi hoặc từ khóa, xem đoạn nguồn kèm mốc thời gian, nhận trạng thái không rõ/không có khi bản ghi không đủ căn cứ, rồi tự duyệt việc chia sẻ đoạn trích mô phỏng.
- Option C — Follow-through Coordinator: AI phát hiện task thiếu owner/deadline, hiển thị evidence và chuẩn bị hành động xác nhận; người dùng duyệt trước khi gửi.
- Link prototype: xem `prototype-link.md`; file prototype Option B: `prototype/option-b.html`; file prototype Option C: `prototype/option-c.html`.

## 4. Đóng góp của từng thành viên

- **Phạm Việt Hưng — 2A202603370:** Phụ trách Option C — Follow-through Coordinator. Đã hoàn thiện đặc tả Critical Interaction, Common Transcript Fixture, Action Queue/canned messages, trạng thái Approve/Cancel/Undo/Reset và prototype HTML tại `prototype/option-c.html`. Đã khai báo dữ liệu synthetic và hỗ trợ kiểm tra tính nhất quán của flow.
- **Võ Thị Phương Nhung — 2A202603918:** TODO: option phụ trách, Decision Table, hỗ trợ đồng đội.
- **Chu Mai Hồng — 2A202603377:** Phụ trách Option B — Resolution Workspace. Đã dựng prototype tra cứu transcript với câu hỏi/từ khóa, evidence kèm timestamp, trạng thái không rõ/không có, chia sẻ đoạn trích có bước duyệt, cancel/undo/reset tại `prototype/option-b.html`. Các hành vi tester và kết luận validation vẫn `TODO` cho đến khi test thực tế.

## 5. Dữ liệu kiểm thử và bài học

Chưa thực hiện test ngày 19.

- Feedback Notes: xem 3 file `prototype-feedback-*.md`.
- Tổng hợp nhóm: xem `group-feedback-synthesis.md`.
- Next Change: `TODO — chỉ điền sau 3 phiên test.`
- Still Unproven: `TODO — chỉ điền sau 3 phiên test.`

## 6. AI Support Log

Xem `ai-support-log.md`. Không dùng tài liệu này để thay thế phần đóng góp cá nhân hoặc dữ liệu quan sát thực tế.

## Tài liệu nguồn ngày 17

`D:\VinAI20K_LAB\Day17\K5-Track1-Day17-Pinky`
