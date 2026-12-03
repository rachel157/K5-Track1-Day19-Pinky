# Prototype Feedback — 2A202603370

- **Facilitator:** Phạm Việt Hưng — `2A202603370`
- **Option phụ trách:** Option C — Follow-through Coordinator
- **Tester ngày 17 cần mời lại:** Võ Quang Hiếu
- **Lịch test ngày 19:** 10:00 ngày 03/12/2026

## Context

- Câu hỏi xác thực bối cảnh: `Gần đây bạn có từng gặp khó khăn khi xác nhận ai phụ trách việc gì và deadline sau một cuộc họp online không?`
- Outcome Task: `Trong tình huống cuộc họp vừa kết thúc, hãy thử dùng lần lượt Option A, B và C để chuyển nội dung thành các task rõ ràng, xử lý điểm chưa chắc chắn và đưa task cần thiết vào trạng thái chờ người phụ trách xác nhận.`

## Fact-First Observations

- **First Action:** Ở Option B, tester tự gõ câu hỏi và không dùng câu gợi ý. Ở Option C và Option A, tester bấm ngay nút hành động chính. Cả 3 bản đều tự chỉ ra điểm bắt đầu.
- **Hesitation / Misunderstanding:**
  - Option B: Dòng ngữ cảnh chữ xám gây khó hiểu.
  - Option C: Có 2 nút xanh làm cùng một việc; ở bước gửi chỉ gửi 1/3 việc nhưng giao diện trông như đã gửi hết.
  - Option A: Mục đổi `"hôm nay"` thành `02/12` khiến tester phải tự nhớ ngày họp mới duyệt được.
- **Evidence Checking:** Ở Option B và Option A, tester mở câu gốc để kiểm chứng. Ở Option C, tester không kiểm chứng được vì không có bản ghi đầy đủ, nên không phát hiện danh sách đang thiếu 2 việc.
- **Help Needed:** `0` lần ở cả 3 bản.
- **Control & Recovery:** Option B có nút `Hoàn tác`. Option A cho phép thêm việc bị sót. Option C sửa xong nhưng trạng thái không cập nhật.
- **Selected Option:** **Option A**
- **Trade-offs:** Chấp nhận thao tác duyệt từng mục để đổi lấy biên bản đủ đầu việc và có câu gốc đối chiếu.
- **Counter-evidence:** Ở Option B, tester có xu hướng tự gõ câu hỏi thay vì bấm vào các câu hỏi gợi ý sẵn; ở Option C, việc thiếu bản ghi đầy đủ khiến tester bỏ sót 2 đầu việc mà không nhận ra.

## Four Cognitive Layers

### OBSERVED

- Mở trang: tự gõ câu hỏi ở Option B (không bấm câu gợi ý); bấm ngay nút chính ở Option A và Option C; không cần hỏi trợ giúp (`0` lần ở cả 3 bản).
- Đọc và kiểm chứng: mở câu gốc để đối chiếu ở A và B; không kiểm chứng được ở C vì thiếu bản ghi và không phát hiện danh sách thiếu 2 việc.
- Điểm ngập ngừng / hiểu nhầm: lúng túng với dòng ngữ cảnh chữ xám ở B; thấy 2 nút xanh làm cùng một việc ở C; phải tự nhớ ngày họp để duyệt mục `"hôm nay"` → `02/12` ở A; hiểu nhầm C đã gửi hết dù thực tế mới gửi 1/3 việc.
- Phục hồi & lựa chọn: dùng/nhận thấy `Hoàn tác` ở B, thêm được việc bị sót ở A, sửa xong nhưng trạng thái không cập nhật ở C; chọn **Option A** vì chấp nhận duyệt từng mục để có biên bản đủ việc kèm câu gốc.

### INTERPRETED

- Người dùng có nhu cầu kiểm chứng thông tin bằng câu gốc trước khi tin tưởng kết quả AI; khi không có bản ghi đối chiếu (Option C), họ khó phát hiện lỗi thiếu đầu việc.
- Trạng thái hệ thống chưa minh bạch (như gửi 1/3 việc trông như gửi hết hoặc sửa xong không đổi trạng thái ở C) làm giảm niềm tin vào cơ chế tự động điều phối.
- Việc quy đổi ngầm ngày tương đối (`"hôm nay"` → `02/12`) tạo thêm gánh nặng trí nhớ nếu không hiển thị rõ đây chỉ là đề xuất kèm ngày họp.

### DECIDED — NEXT CHANGE

- Cần đối chiếu thêm với 2 phiên test độc lập còn lại của Nhung và Hồng trước khi chốt `1 Next Change` duy nhất cho cả nhóm trong `group-feedback-synthesis.md`.

### STILL UNPROVEN

- Chưa đủ bằng chứng để kết luận Option A phù hợp với mọi nhóm hoặc khi cuộc họp dài hơn/có nhiều đầu việc hơn.
- Chưa kiểm chứng liệu sau khi gửi biên bản từ Option A vào nhóm chat, các thành viên có thực sự đọc và xác nhận đầu việc hay vẫn cần cơ chế follow-through như Option C.
