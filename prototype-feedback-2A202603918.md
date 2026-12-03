# Prototype Feedback — 2A202603918

- **Facilitator:** Võ Thị Phương Nhung — `2A202603918`
- **Option phụ trách:** Option A — Biên bản nháp có kiểm chứng
- **Tester ngày 17 cần mời lại:** Interviewee N01 (tên chưa được ghi nhận trong tài liệu ngày 17)
- **Lịch test ngày 19:** 10:00 ngày 03/12/2026

## Context

- Câu hỏi xác thực bối cảnh: `Gần đây bạn có từng gặp khó khăn khi xác nhận ai phụ trách việc gì và deadline sau một cuộc họp online không?`
- Outcome Task: `Trong tình huống cuộc họp vừa kết thúc, hãy thử dùng lần lượt Option A, B và C để chuyển nội dung thành các task rõ ràng, xử lý điểm chưa chắc chắn và đưa task cần thiết vào trạng thái chờ người phụ trách xác nhận.`

## Fact-First Observations

- **First Action:** Nhìn vào khung tóm tắt rồi bấm ngay nút xanh `Rà soát biên bản nháp` (Option A); điểm bắt đầu ở cả 3 bản đều dễ thấy.
- **Hesitation / Misunderstanding:**
  - Do dự ở Option A vì sợ bấm `Duyệt, nhờ nhóm xác nhận...` sẽ gửi tin nhắn luôn.
  - Khựng lại ở Option C khi công việc đã đủ thông tin vẫn hiển thị nút `Xử lý thông tin chưa rõ`.
  - Hiểu nhầm ở Option C: tưởng bấm `Xử lý thông tin chưa rõ` ở mục `Kiểm tra bản mẫu` sẽ gửi yêu cầu hỏi Nhung, nhưng thực tế chỉ mở khung sửa tay.
- **Evidence Checking:** Chỉ bấm `Xem câu gốc` ở các mục cảnh báo màu vàng (Option A), lướt qua các mục có độ tin cậy `Cao` và không phát hiện công việc bị sót ở mốc `00:17:05`.
- **Help Needed:** Hỏi điều phối `1` lần ở Option C: *"Mình lưu sửa việc Báo cáo tiến độ rồi sao trên thẻ vẫn ghi Chưa rõ?"*
- **Control & Recovery:** Sửa và `Hoàn tác` ở Option A mượt; ở Option C bị kẹt vì sửa xong số đếm không đổi và nút đặt lại không xóa hết trạng thái cũ.
- **Selected Option:** **Option A**
- **Trade-offs:** Chấp nhận tốn công duyệt từng mục bằng tay để đổi lấy sự yên tâm, đầy đủ và có câu gốc đối chiếu trước khi gửi nhóm.
- **Counter-evidence:** Dù Option A có bảng `Bản chép lời` ngay bên cạnh và nút `+ Thêm mục trợ lý bỏ sót`, tester vẫn chỉ kiểm tra câu gốc ở các mục viền vàng và bỏ qua mục bị sót ở `00:17:05`.

## Four Cognitive Layers

### OBSERVED

- Mở trang: nhìn khung tóm tắt rồi bấm ngay `Rà soát biên bản nháp` (Option A); nhận diện được điểm bắt đầu ở cả 3 bản.
- Điểm do dự & hiểu nhầm: dừng lại trước nút `Duyệt, nhờ nhóm xác nhận...` ở A vì lo bấm là gửi ngay; khựng lại ở C khi việc đủ thông tin vẫn có nút `Xử lý thông tin chưa rõ`; tưởng nút đó trên mục `Kiểm tra bản mẫu` sẽ gửi câu hỏi cho Nhung nhưng thực tế chỉ mở form sửa tay.
- Kiểm chứng minh chứng: chỉ bấm `Xem câu gốc` ở mục cảnh báo vàng (Option A), lướt qua mục độ tin cậy `Cao`, không phát hiện việc bị sót ở `00:17:05`.
- Trợ giúp & phục hồi: hỏi điều phối `1` lần ở C — *"Mình lưu sửa việc Báo cáo tiến độ rồi sao trên thẻ vẫn ghi Chưa rõ?"*; thao tác Sửa và `Hoàn tác` ở A mượt; bị kẹt ở C khi số đếm không đổi sau sửa và nút đặt lại không xóa hết trạng thái cũ.
- Lựa chọn: chọn **Option A** để đổi lấy sự yên tâm, đầy đủ và có câu gốc đối chiếu dù phải duyệt từng mục bằng tay.

### INTERPRETED

- Cờ cảnh báo viền vàng giúp người dùng tập trung kiểm tra các mục thiếu thông tin, nhưng đồng thời có thể tạo hiệu ứng tin tưởng nhanh vào các mục `Độ tin cậy: Cao` và khiến họ không đọc hết bản chép lời để tìm việc AI bỏ sót.
- Nhãn nút ở Option A (`Duyệt, nhờ nhóm xác nhận...`) cần phân biệt rõ hơn giữa "chốt mục trong bản nháp" và "gửi tin nhắn thật vào nhóm".
- Các nhãn nút trùng lặp/lệch kỳ vọng và lỗi không cập nhật trạng thái ở Option C trực tiếp phá vỡ mô hình tâm lý và buộc tester phải hỏi người điều phối.

### DECIDED — NEXT CHANGE

- Đối chiếu cùng bản feedback của Hưng (`2A202603370`) và Hồng (`2A202603377`) để chốt `1 Next Change` duy nhất cho nhóm trong `group-feedback-synthesis.md`.

### STILL UNPROVEN

- Chưa rõ cách nhắc hoặc cơ chế nào giúp người dùng phát hiện các đầu việc bị AI bỏ sót (như mốc `00:17:05`) mà không phải đọc lại toàn bộ bản chép lời dài 60 phút.
- Chưa kiểm chứng liệu mức độ sẵn lòng duyệt từng mục ở Option A có giữ nguyên khi cuộc họp có nhiều đầu việc hơn.
