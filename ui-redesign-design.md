# Option C Dashboard UI Redesign — Design

## Intent

Cải thiện prototype Option C hiện có để người thử nhanh chóng hiểu cuộc họp, phát hiện task cần xử lý, kiểm tra bằng chứng, duyệt hành động follow-through và khôi phục nếu đổi ý.

## Goals

- Tạo giao diện dashboard điều phối công việc có phân cấp thị giác rõ.
- Làm nổi bật các task thiếu owner/deadline mà không khiến task đã rõ lấn át.
- Tách bạch đề xuất AI, evidence, quyết định của người dùng và trạng thái sau hành động.
- Làm rõ rằng AI chưa gửi thông báo nào trước khi người dùng duyệt.
- Giữ mọi hành vi hiện có: review, resolve, preview, approve/send simulation, cancel, undo, reject và reset.
- Giữ nguyên Common Contract và synthetic fixture.

## Non-goals

- Không thêm backend, API hoặc LLM thật.
- Không gửi tin nhắn thật hoặc tạo reminder thật.
- Không đổi cơ chế Option C hay nội dung fixture.
- Không xây hệ thống quản lý project đầy đủ.

## Approaches considered

1. **Dashboard điều phối công việc (selected):** hiển thị overview và Action Queue cùng nhau; ưu tiên vùng cần quyết định. Cân bằng được toàn cảnh và hành động.
2. Wizard từng bước: giảm tải nhận thức nhưng làm mất tổng quan queue.
3. Inbox triage: nhấn mạnh cảnh báo nhưng có thể làm lệch cảm nhận thành một công cụ xử lý alert.

Dashboard được chọn vì phù hợp mục tiêu Option C: chuyển transcript thành task cần xác nhận/theo dõi, đồng thời giúp tester so sánh các thông tin trong cùng một ngữ cảnh.

## Design outline

- Header: tên cuộc họp, thời lượng, trạng thái transcript, nhãn synthetic prototype.
- Stepper ba bước: Context → Review → Confirm.
- Dashboard Review: summary counts, khu vực “Cần bạn quyết định”, danh sách Action Queue.
- Task card: title, owner, deadline, confidence, trạng thái và evidence có thể mở/đọc.
- Resolution panel: Ask group / Edit manually / Mark unresolved; cho phép sửa draft message.
- Confirm screen: recipient, content, evidence, impact/status; Approve, Edit, Cancel.
- Success/cancel/undo states rõ ràng; reset path có thể tìm thấy nhưng không cạnh tranh CTA chính.
- Responsive behavior: xếp cột dọc ở màn hình nhỏ.

## Constraints

- Chỉ chỉnh `prototype/option-c.html` trừ khi kiểm tra cho thấy cần sửa tài liệu hướng dẫn liên quan.
- Không dùng thư viện ngoài.
- Nội dung synthetic phải tiếp tục được đánh dấu.
- Prototype chỉ mô phỏng thao tác; không có side effect ngoài trang.

## Acceptance criteria

- Người dùng nhận ra ngay task nào cần quyết định và vì sao.
- Evidence, uncertainty và hành động được phân tách rõ.
- Người dùng có thể đi qua Context → Review → Confirm.
- Approve thể hiện trạng thái chờ owner xác nhận mà không gửi thật.
- Edit/Cancel/Undo/Reject/Reset đều hoạt động.
- Layout dùng được trên desktop và viewport hẹp.
- Không thay đổi transcript fixture hoặc ý nghĩa Option C.
