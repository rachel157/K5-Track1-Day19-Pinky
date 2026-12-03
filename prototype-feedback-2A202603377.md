# Prototype Feedback — 2A202603377

- **Facilitator:** Chu Mai Hồng — `2A202603377`
- **Option phụ trách:** Option B — Resolution Workspace
- **Tester ngày 17 cần mời lại:** Nguyễn Tuấn Phong
- **Lịch test ngày 19:** 10:00 ngày 03/12/2026

## Context

- Câu hỏi xác thực bối cảnh: `Gần đây bạn có từng gặp khó khăn khi xác nhận ai phụ trách việc gì và deadline sau một cuộc họp online không?`
- Outcome Task: `Trong tình huống cuộc họp vừa kết thúc, hãy thử dùng lần lượt Option A, B và C để chuyển nội dung thành các task rõ ràng, xử lý điểm chưa chắc chắn và đưa task cần thiết vào trạng thái chờ người phụ trách xác nhận.`

## Fact-First Observations

- **First Action:** Bấm thẳng vào câu hỏi gợi ý đầu tiên `"Ai phụ trách báo cáo tiến độ tuần này?"` ở Option B thay vì tự gõ.
- **Hesitation / Misunderstanding:**
  - Bị chựng lại ở Bước 2 Option A khi nút `Xem trước tin nhắn nhóm` bị mờ, mất vài giây mới nhận ra phải duyệt hết cả mục `Quyết định`.
  - Hiểu nhầm ở Option B: tưởng bấm `▶` sẽ nghe được âm thanh thật, và tưởng tự gõ câu hỏi mới sẽ được AI tóm tắt nhưng hệ thống chỉ lọc theo từ khóa.
- **Evidence Checking:** Đọc kỹ đoạn trích dẫn và cảnh báo `"Bản ghi không nói rõ"` ở Option B; ở Option A chủ yếu lướt nhanh các thẻ màu xanh/vàng.
- **Help Needed:** Hỏi điều phối `2` lần: hỏi vì sao audio ở Option B không có tiếng và hỏi cách gửi xác nhận cho việc `Kiểm tra bản mẫu` ở Option C.
- **Control & Recovery:** Đổi câu hỏi, lọc lại bản ghi và quay lại sửa lời nhắn ở Option B dễ dàng; ở Option A sau khi sửa phần `Tóm tắt` thì thấy bị mất mốc thời gian câu gốc.
- **Selected Option:** **Option B**
- **Trade-offs:** Chấp nhận không có biên bản tổng hợp sẵn ngay sau họp, đổi lấy tốc độ tìm đúng câu gốc kèm mốc thời gian bất cứ lúc nào cần.
- **Counter-evidence:** Dù giao diện Option B có dòng mô tả âm thanh mô phỏng và ghi chú tìm theo từ khóa, tester vẫn kỳ vọng nút `▶` phát tiếng thật và câu hỏi tự gõ sẽ có câu trả lời tóm tắt.

## Four Cognitive Layers

### OBSERVED

- Mở trang: bấm thẳng vào câu gợi ý đầu tiên `"Ai phụ trách báo cáo tiến độ tuần này?"` ở Option B thay vì tự gõ.
- Kiểm chứng minh chứng: đọc kỹ đoạn trích dẫn và cảnh báo `"Bản ghi không nói rõ"` ở B; ở A chỉ lướt nhanh các thẻ màu xanh/vàng.
- Điểm ngập ngừng & hiểu nhầm: chựng lại ở Bước 2 Option A khi nút `Xem trước tin nhắn nhóm` bị mờ (mất vài giây mới thấy cần duyệt hết cả `Quyết định`); tưởng bấm `▶` ở B sẽ nghe được tiếng thật; tưởng tự gõ câu hỏi mới ở B sẽ được AI tóm tắt nhưng chỉ ra kết quả lọc từ khóa.
- Trợ giúp & phục hồi: hỏi điều phối `2` lần (vì sao audio ở B không có tiếng; cách gửi xác nhận cho việc `Kiểm tra bản mẫu` ở C); đổi câu hỏi/lọc bản ghi/sửa lời nhắn ở B dễ dàng; sửa `Tóm tắt` ở A làm mất mốc thời gian câu gốc.
- Lựa chọn: chọn **Option B** — chấp nhận không có biên bản tổng hợp sẵn ngay sau họp để đổi lấy tốc độ tìm đúng câu gốc kèm mốc thời gian khi cần.

### INTERPRETED

- Với người dùng ưu tiên tốc độ tra cứu lại thông tin khi có nhu cầu (retrieval), Option B mang lại cảm giác kiểm soát cao và ít công sức hơn việc phải duyệt từng mục của Option A.
- Cơ chế khóa nút `Xem trước tin nhắn nhóm` ở Option A cần giải thích rõ ngay bên cạnh là còn thiếu mục nào (ví dụ Quyết định vs Đầu việc), và việc sửa tóm tắt không nên làm mất liên kết mốc thời gian gốc.
- Ở Option B, kỳ vọng của người dùng về trình phát audio và câu hỏi tự do cao hơn khả năng mô phỏng hiện tại, nên cần truyền đạt giới hạn rõ hơn ngay tại nút `▶` và ô tìm kiếm.

### DECIDED — NEXT CHANGE

- Đối chiếu cùng bản feedback của Hưng (`2A202603370`) và Nhung (`2A202603918`) để chốt `1 Next Change` duy nhất cho nhóm trong `group-feedback-synthesis.md`.

### STILL UNPROVEN

- Chưa kiểm chứng liệu chỉ tra cứu và gửi đoạn trích (Option B) có đủ giúp nhóm chốt được người phụ trách cho các đầu việc vốn chưa được nói rõ trong cuộc họp hay không.
- Chưa rõ khi số lượng câu hỏi thực tế đa dạng hơn 6 câu gợi ý sẵn, mức độ tin tưởng của người dùng vào chế độ lọc từ khóa của Option B sẽ thay đổi thế nào.
