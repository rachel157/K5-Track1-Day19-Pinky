# Prototype Links

- **Công cụ:** HTML/CSS/JS tĩnh (chạy trực tiếp trên trình duyệt, không cần API thật).
- **Quyền truy cập:** Repo public trên GitHub (`https://github.com/rachel157/K5-Track1-Day19-Pinky`). Sau khi push và bật **GitHub Pages** (`Settings → Pages → Branch: main / root`), cả 3 link công khai bên dưới mở được ở cửa sổ ẩn danh cho Giảng viên, Trợ giảng và Tester.

## Link 3 Micro-prototype (A / B / C)

| Option | Thành viên phụ trách | File trong repo | Link công khai (GitHub Pages) |
|---|---|---|---|
| **Option A — Biên bản nháp có kiểm chứng** | Võ Thị Phương Nhung (`2A202603918`) | `prototype/option-a.html` | https://rachel157.github.io/K5-Track1-Day19-Pinky/prototype/option-a.html |
| **Option B — Resolution Workspace** | Chu Mai Hồng (`2A202603377`) | `prototype/option-b.html` | https://rachel157.github.io/K5-Track1-Day19-Pinky/prototype/option-b.html |
| **Option C — Follow-through Coordinator** | Phạm Việt Hưng (`2A202603370`) | `prototype/option-c.html` | https://rachel157.github.io/K5-Track1-Day19-Pinky/prototype/option-c.html |

## Thứ tự test luân phiên A/B/C (chống thiên kiến thứ tự)

- **Phiên 1 (Hưng — Tester: Võ Quang Hiếu):** `Option A → Option B → Option C`
- **Phiên 2 (Nhung — Tester: Interviewee N01):** `Option B → Option C → Option A`
- **Phiên 3 (Hồng — Tester: Nguyễn Tuấn Phong):** `Option C → Option A → Option B`

> **Reset path:** Cả 3 prototype đều có nút `Đặt lại bản mô phỏng` ở cuối trang để đưa toàn bộ trạng thái về màn hình `1 · Bối cảnh cuộc họp` trước khi chuyển sang người dùng tiếp theo.

## Ghi chú kiểm thử từng Option

### Option A — Test note
- Luồng chính: `1 · Bối cảnh cuộc họp → 2 · Rà soát biên bản (kèm Bản chép lời) → 3 · Xem trước & gửi`.
- Dùng bản ghi 18 đoạn (02/12, 60 phút), dữ liệu và đề xuất là mô phỏng.
- Nút `Duyệt và gửi vào nhóm` chỉ mô phỏng, có `Hủy` và `Hoàn tác`.

### Option B — Test note
- Luồng chính: `1 · Bối cảnh cuộc họp → 2 · Tra cứu (câu hỏi/gợi ý/mục lục/bộ lọc) → 3 · Chia sẻ đoạn trích`.
- Kết quả không rõ hoặc không có trong bản ghi được hiển thị rõ, không tự đoán owner/deadline.
- Chia sẻ cần người dùng duyệt; `Hủy`/`Hoàn tác` chỉ mô phỏng, không gửi tin nhắn thật.

### Option C — Test note
- Luồng chính: `1 · Bối cảnh cuộc họp → 2 · Danh sách công việc → 3 · Xác nhận gửi`.
- Nút `Duyệt và gửi yêu cầu` chỉ mô phỏng trạng thái, không gửi tin nhắn thật; dữ liệu và AI output đều là synthetic/canned output.
