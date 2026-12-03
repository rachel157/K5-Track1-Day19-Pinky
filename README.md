# K5 Track 1 — Lab ngày 19 — Pinky

## Trạng thái

- Giai đoạn 0 (Chuẩn bị đầu vào từ ngày 17): Hoàn tất (`Giai_doan_0_checklist.md`).
- Chặng 1 (Khoá giả thuyết — Gate 1): Hoàn tất (`change_1_khoa_gia_thuyet.md`).
- Chặng 2–3 (3 Solution Options & Human–AI Design Pass — Gate 2, 3): Hoàn tất (`three-option-design-sheet.md`).
- Chặng 4 (3 Micro-prototype & Kiểm thử chéo — Gate 4): Hoàn tất (`prototype/option-a.html`, `prototype/option-b.html`, `prototype/option-c.html`, `cross-test-notes.md`).
- Chặng 5–6 (Test 3 người & Tổng hợp Next Change — Gate 5): Hoàn tất (`prototype-feedback-*.md`, `group-feedback-synthesis.md`).

---

## 1. Case của nhóm

**Case 6 — Meeting notes: Biên bản và chia việc tự động** (kế thừa đúng case đã chọn ở ngày 17).  
Danh sách thành viên và phân công xem tại `TEAM.md`.

---

## 2. Hypothesis Problem

Phát biểu chuẩn 5 thành tố (xem chi tiết bằng chứng nguyên văn ngày 17 tại `change_1_khoa_gia_thuyet.md`):

> Khi **[Situation]** một cuộc họp online (ví dụ họp check tiến độ tuần, 4–6 thành viên) vừa kết thúc và phát sinh nhiều quyết định/đầu việc, **[User]** người chịu trách nhiệm tổng hợp biên bản và theo dõi đầu việc (người chủ trì hoặc thư ký được phân công) gặp khó khi **[Job]** chuyển nội dung cuộc họp thành một danh sách hành động rõ ràng (quyết định, đầu việc, người phụ trách, hạn) và đảm bảo mỗi người xác nhận + thực hiện, bởi vì **[Barrier]** thông tin được nói rải rác trong lúc họp, còn quy trình hiện tại phải ghi chú tay, tua lại recording 1–2 tiếng, lục chat và hỏi lại người tham dự để xác nhận owner, dẫn đến **[Consequence]** biên bản thiếu/sai người phụ trách, thành viên không rõ mình phải làm gì, và một số việc bị chậm hoặc cả nhóm miss deadline.

**Bằng chứng kế thừa từ Insight Summary ngày 17:**

- Một đầu việc không rõ owner khiến các thành viên đều nghĩ người khác sẽ làm; nhóm phải lục lại tin nhắn và hỏi người tham dự (phỏng vấn của Phạm Việt Hưng — Võ Quang Hiếu).
- Nhắc deadline thủ công dễ thất bại khi người nhắc quên, dẫn đến cả nhóm miss deadline (phỏng vấn của Võ Thị Phương Nhung — Interviewee N01).
- Cuộc họp dài 1–2 tiếng xem lại rất mất thời gian, dễ không tìm đúng trọng điểm hoặc tìm thiếu (phỏng vấn của Chu Mai Hồng — Nguyễn Tuấn Phong).

**Ẩn số cần kiểm chứng ở ngày 19:**

- Người dùng cần hỗ trợ nhất ở **capture**, **retrieval** hay **follow-through**?
- Họ có tin kết quả AI trích xuất owner/deadline không, hay sẽ phải sửa lại?
- Họ muốn AI tự động đến mức nào và muốn giữ quyền kiểm soát ở bước nào?
- Minh chứng từ transcript/recording có giúp họ phát hiện lỗi của AI không?

---

## 3. Three Solution Options

Chi tiết thiết kế, Comparison Contract 70/30, Distance Check và Human–AI Decision Table xem tại `three-option-design-sheet.md`. Link mở trực tiếp xem tại `prototype-link.md`.

- **Option A — Biên bản nháp có kiểm chứng** (`prototype/option-a.html`, Võ Thị Phương Nhung phụ trách): AI tự soạn sẵn biên bản nháp gồm tóm tắt, quyết định và đầu việc kèm câu gốc, mốc thời gian và cờ cảnh báo viền vàng; người dùng bắt buộc rà soát (Duyệt / Sửa / Bỏ / Thêm mục bị sót) trước khi xem trước và duyệt gửi tin nhắn vào nhóm chat.
- **Option B — Resolution Workspace** (`prototype/option-b.html`, Chu Mai Hồng phụ trách): Người dùng chủ động tra cứu transcript bằng câu hỏi, câu gợi ý, từ khóa, mục lục hoặc bộ lọc; workspace trả về câu gốc kèm người nói, mốc thời gian và trạng thái `Tìm thấy` / `Bản ghi không nói rõ` / `Không có trong bản ghi`, rồi cho người dùng duyệt trước khi chia sẻ đoạn trích mô phỏng.
- **Option C — Follow-through Coordinator** (`prototype/option-c.html`, Phạm Việt Hưng phụ trách): AI biến nội dung họp thành Action Queue, phát hiện công việc thiếu owner/deadline, hiển thị bằng chứng và đề xuất hành động xử lý (Hỏi nhóm / Sửa thủ công / Để xử lý sau); người dùng xem trước và duyệt trước khi chuyển task sang trạng thái chờ người phụ trách xác nhận.

---

## 4. Đóng góp của từng thành viên

- **Phạm Việt Hưng — `2A202603370`:** Phụ trách **Option C — Follow-through Coordinator**. Hoàn thiện đặc tả cơ chế, Critical Interaction, Common Transcript Fixture, đóng góp phần Option C vào Human–AI Decision Table và dựng prototype tại `prototype/option-c.html`. Chủ trì phiên kiểm thử trọn bộ A/B/C với tester Võ Quang Hiếu (`prototype-feedback-2A202603370.md`), hỗ trợ kiểm thử chéo và tổng hợp hồ sơ nhóm.
- **Võ Thị Phương Nhung — `2A202603918`:** Phụ trách **Option A — Biên bản nháp có kiểm chứng**. Dựng prototype rà soát biên bản nháp kèm bản chép lời, câu gốc, cờ cảnh báo và thêm mục bị sót tại `prototype/option-a.html`, đóng góp phần Option A vào Human–AI Decision Table và chủ trì phiên kiểm thử trọn bộ A/B/C với tester Interviewee N01 (`prototype-feedback-2A202603918.md`).
- **Chu Mai Hồng — `2A202603377`:** Phụ trách **Option B — Resolution Workspace**. Hoàn thiện đặc tả cơ chế tra cứu/evidence, đóng góp phần Option B vào Human–AI Decision Table và dựng prototype tra cứu transcript kèm timestamp, trạng thái không rõ/không có, chia sẻ có duyệt và Cancel/Undo/Reset tại `prototype/option-b.html`. Chủ trì phiên kiểm thử trọn bộ A/B/C với tester Nguyễn Tuấn Phong (`prototype-feedback-2A202603377.md`).

---

## 5. Dữ liệu kiểm thử và bài học

Nhóm đã thực hiện 3 phiên kiểm thử độc lập với đúng 3 người đã phỏng vấn ở ngày 17, cho mỗi tester trải nghiệm đủ A/B/C trên cùng Outcome Task. Chi tiết từng phiên xem tại `prototype-feedback-2A202603370.md`, `prototype-feedback-2A202603918.md`, `prototype-feedback-2A202603377.md` và bảng tổng hợp đầy đủ tại `group-feedback-synthesis.md`.

### Tóm tắt 3 phiên kiểm thử

| Phiên | Tester | Điểm tắc nghẽn chính (Major Breakdown) | Option chọn | Đánh đổi chấp nhận (Key Trade-off) |
|---|---|---|---|---|
| `2A202603370` (Hưng) | Võ Quang Hiếu | C thiếu bản ghi nên không kiểm chứng được và bỏ sót 2 việc; gửi 1/3 việc nhưng trông như gửi hết; sửa xong trạng thái không đổi. B có dòng ngữ cảnh chữ xám khó hiểu; A quy đổi `"hôm nay"` → `02/12` buộc tự nhớ ngày họp. | **Option A** | Chấp nhận duyệt từng mục để có biên bản đủ việc và có câu gốc đối chiếu. |
| `2A202603918` (Nhung) | Interviewee N01 | C có nút `Xử lý thông tin chưa rõ` trên việc đã đủ thông tin; sửa xong thẻ vẫn `Chưa rõ` (hỏi điều phối 1 lần); Reset chưa xóa sạch. A gây lo bấm `Duyệt, nhờ nhóm xác nhận...` sẽ gửi luôn; lướt qua mục tin cậy Cao nên không thấy việc bị sót ở `00:17:05`. | **Option A** | Chấp nhận tốn công duyệt từng mục bằng tay để đổi lấy sự yên tâm, đầy đủ và có câu gốc trước khi gửi nhóm. |
| `2A202603377` (Hồng) | Nguyễn Tuấn Phong | Hỏi điều phối 2 lần (audio ở B không có tiếng; cách gửi xác nhận việc `Kiểm tra bản mẫu` ở C). A bị chựng khi nút `Xem trước` bị mờ (chưa rõ còn thiếu mục Quyết định) và sửa Tóm tắt làm mất timestamp. B tưởng tự gõ sẽ được AI tóm tắt nhưng chỉ lọc từ khóa. | **Option B** | Chấp nhận không có biên bản tổng hợp sẵn ngay sau họp để đổi lấy tốc độ tìm đúng câu gốc kèm mốc thời gian bất cứ lúc nào cần. |

### Group Next Change

- **Một Next Change duy nhất:** **Lấy Option A (Biên bản nháp có kiểm chứng) làm luồng chính sau họp, tích hợp ô tìm kiếm/lọc câu gốc của Option B ngay trên bảng Bản chép lời của A, đồng thời sửa các điểm ngập ngừng khi rà soát của A** (làm rõ `02/12` từ `"hôm nay"` chỉ là đề xuất kèm ngày họp, phân biệt rõ nút *"Chốt vào bản nháp"* vs *"Gửi vào nhóm"*, hiển thị rõ mục còn thiếu khi nút `Xem trước` đang khóa, và giữ mốc thời gian khi sửa Tóm tắt).
- **Still Unproven:**
  - Chưa chứng minh được liệu sau khi gửi biên bản từ Option A vào nhóm chat, các thành viên có thực sự đọc và xác nhận đầu việc hay vẫn quên/trễ deadline (nhu cầu follow-through của Option C chưa bị bác bỏ hoàn toàn vì phiên test này C bị ảnh hưởng bởi lỗi tương tác và thiếu bản ghi).
  - Chưa chứng minh được mức độ sẵn lòng duyệt từng mục của người dùng khi cuộc họp dài 1–2 tiếng có nhiều đầu việc hơn (10–15 việc).
  - Không tuyên bố giải pháp đã được chứng minh (validated) chỉ từ 3 phiên thử nghiệm ngắn.

---

## 6. AI Support Log

Nhóm sử dụng **Claude** và **Antigravity (Gemini)** để hỗ trợ rà soát đầu vào ngày 17, dựng bộ khung repo, tạo dữ liệu transcript mô phỏng (synthetic/canned output), hỗ trợ viết HTML/CSS/JS cho prototype và chạy kiểm thử chéo nội bộ trước khi test thật. Nhóm tự rà soát, đối chiếu tính nhất quán với tài liệu ngày 17, thực hiện 3 phiên kiểm thử thực tế độc lập và không dùng AI bịa đặt trích dẫn hay phản hồi tester. Chi tiết từng lần sử dụng xem tại `ai-support-log.md`.

## Tài liệu nguồn ngày 17

`D:\VinAI20K_LAB\Day17\K5-Track1-Day17-Pinky`
