# Prototype Links

- **Công cụ:** HTML/CSS/JS tĩnh.
- **Quyền truy cập:** File local trong repo; cần nhóm chọn cách host công khai trước khi test ngoài repo.
- **Option A:** TODO — thành viên phụ trách Option A bổ sung.
- **Option B:** `prototype/option-b.html` — Chu Mai Hồng phụ trách.
- **Option C:** `prototype/option-c.html`
- **Thứ tự test:** TODO — nhóm xác nhận thứ tự luân phiên A/B/C.
- **Reset path:** Mỗi prototype có nút reset; Option B đưa mô phỏng về màn hình Bối cảnh cuộc họp, Option C đưa về Common Context.

## Option B — Test note

- Mở `prototype/option-b.html` trong trình duyệt.
- Dùng cùng transcript fixture synthetic với A/C; dữ liệu và câu trả lời là mô phỏng.
- Luồng chính: `Context → Lookup → Evidence/timestamp → Share preview`.
- Kết quả không rõ hoặc không có trong bản ghi được hiển thị rõ, không tự đoán owner/deadline.
- Chia sẻ cần người dùng duyệt; Cancel/Undo chỉ mô phỏng, không gửi tin nhắn thật.
- Dùng `Đặt lại bản mô phỏng` để quay về trạng thái ban đầu.

## Option C — Test note

- Mở `prototype/option-c.html` trong trình duyệt.
- Dùng cùng transcript fixture với A/B.
- Luồng chính: `Context → Review → Confirm`.
- Nút `Approve & send for confirmation` chỉ mô phỏng trạng thái, không gửi tin nhắn thật.
- Dữ liệu và AI output đều là synthetic/canned output.
