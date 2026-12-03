# Bản kiểm thử chéo (Cross-Test Sheets) — Nhóm Pinky (Hưng · Nhung · Hồng)

> **Mục đích:** Cả nhóm kiểm thử chéo 3 prototype **A → B → C** trên cùng Transcript Fixture và cùng Outcome Task trước khi mời tester ngày 17.  
> **Ghi chú minh bạch:** Dữ liệu dưới đây được tổng hợp từ kết quả kiểm thử trực tiếp 3 prototype (`option-a.html`, `option-b.html`, `option-c.html`) trên trình duyệt. Bản 2 (Nhung) và Bản 3 (Hồng) được điền sẵn từ kết quả quan sát thực tế trên prototype để 2 bạn rà soát, bổ sung cảm nhận cá nhân và tự xác nhận trước khi tick checklist.

## Cấu hình kiểm thử chung (dùng cho cả 3 bản)

- **Transcript Fixture:** Cuộc họp *Họp kiểm tra tiến độ dự án* (02/12, 60 phút, 4 người tham dự). *(Lưu ý: A & B dùng bản 18 đoạn có timestamp; C đang dùng bản 4 câu rút gọn).*
- **Outcome Task:** Xác nhận quyết định, đầu việc, người phụ trách (owner) và hạn hoàn thành (deadline); xử lý thông tin chưa rõ; chuẩn bị/gửi yêu cầu xác nhận cho nhóm.
- **Thứ tự thống nhất:** `Option A` (`prototype/option-a.html`) → `Option B` (`prototype/option-b.html`) → `Option C` (`prototype/option-c.html`).
- **7 tiêu chí bắt buộc:**
  1. Có hiểu điểm bắt đầu không?
  2. Có biết AI đang làm gì không?
  3. Có xem được evidence không?
  4. Có sửa được kết quả không?
  5. Có hủy hoặc hoàn tác được không?
  6. Có biết trạng thái hiện tại không?
  7. Reset có đưa prototype về trạng thái ban đầu không?

---

## Bản 1 — Phạm Việt Hưng (`2A202603370`)

- **Vai trò:** Phụ trách Option C — kiểm thử chéo Option A, Option B (và rà lại Option C).
- **Trạng thái:** **Đã hoàn thành** (đã kiểm thử trực tiếp trên trình duyệt).

### Kết quả 7 tiêu chí

| # | Tiêu chí | Option A (`option-a.html`) | Option B (`option-b.html`) | Option C (`option-c.html`) |
|---|---|---|---|---|
| 1 | Hiểu điểm bắt đầu | **Đạt.** Rõ bối cảnh, số lượng mục nháp, cảnh báo chưa gửi và CTA chính. | **Đạt.** Có tình huống tin nhắn cụ thể, cam kết chỉ trích dẫn và CTA `"Bắt đầu tra cứu"`. | **Đạt.** Có bối cảnh, 4 câu mẫu, thông báo người dùng quyết định và CTA `"Xem danh sách công việc"`. |
| 2 | Biết AI đang làm gì | **Đạt.** Có độ tin cậy, cờ cảnh báo vàng và giải thích lý do không tự đoán. | **Đạt.** Phân biệt rõ 4 trạng thái (Tìm thấy / Không nói rõ / Không có / Theo từ khóa). | **Đạt một phần.** Chia 2 nhóm rõ, nhưng thẻ `"Cập nhật tài liệu dự án"` (đã đủ thông tin) vẫn có nút `"Xử lý thông tin chưa rõ"`. |
| 3 | Xem được evidence | **Đạt.** `"Xem câu gốc"` mở câu nguyên văn + timestamp và tô sáng đúng dòng trong bản chép lời. | **Đạt.** Kèm câu gốc, người nói, timestamp, trình phát mô phỏng, mục lục và bộ lọc. | **Chưa đầy đủ.** Chỉ có 1 câu trích dẫn tĩnh trên thẻ, không có timestamp hay bản chép lời đầy đủ. |
| 4 | Sửa được kết quả | **Đạt.** Sửa tóm tắt, sửa quyết định/đầu việc (kiểm tra `dd/mm`), thêm mục bị sót. | **Đạt (bước chia sẻ).** Đổi người nhận và sửa lời nhắn, preview cập nhật ngay; giữ nguyên câu gốc. | **Lỗi.** Sửa `"Chuẩn bị báo cáo tiến độ"` chỉ hiện `alert`, không đổi thẻ; sửa `"Kiểm tra bản mẫu"` không cập nhật owner/mô tả và lặp pill nếu lưu lại. |
| 5 | Hủy hoặc hoàn tác | **Đạt.** Có `Hủy sửa`, `Bỏ` → `Hoàn tác`, `Quay lại sửa`, `Hủy` gửi và `Hoàn tác` sau khi gửi. | **Đạt một phần.** Có `Quay lại tra cứu`, `Hủy` và `Hoàn tác` sau gửi; `Hủy` ở Bước 3 chỉ hiện thông báo, chưa thoát luồng gửi. | **Lỗi một phần.** `"Bỏ đề xuất"` ở `"Chuẩn bị báo cáo tiến độ"` chỉ hiện `alert`; `Hoàn tác` sau gửi không đồng bộ Bước 2/Timeline. |
| 6 | Biết trạng thái hiện tại | **Đạt phần lớn.** Bộ đếm `X/6 mục đã rà soát` và timeline rõ; badge `"Cần bạn duyệt"` ở Bước 3 chưa đổi sau khi gửi. | **Đạt phần lớn.** Bộ đếm đoạn, thanh thời gian và timeline rõ; badge `"Cần bạn duyệt"` ở Bước 3 chưa đổi sau khi gửi. | **Lỗi.** Số tổng quan (`2 / 1 / 0`) không đổi sau khi sửa/bỏ/gửi; không rõ gửi bao nhiêu trên tổng số task; timeline Bước 3 đứng yên sau gửi. |
| 7 | Reset về trạng thái ban đầu | **Đạt.** Khôi phục toàn bộ 6 mục, tóm tắt, highlight, timeline và quay về Bước 1. | **Đạt.** Dừng phát, đưa thời gian về `00:00:00`, xóa tìm kiếm/kết quả, đặt lại bộ lọc `18/18` và về Bước 1. | **Không đạt.** Không reset thẻ `"Cập nhật tài liệu dự án"` đã sửa, không reset trạng thái `"Đã bỏ qua đề xuất"`, không reset input trong form. |

### Lỗi đã quan sát riêng (Bản của Hưng)

- **A:** `"hôm nay"` được quy đổi thành `02/12` trên pill hạn (`"Hạn: 02/12 · quy đổi từ “hôm nay”"`), cần làm rõ đây chỉ là đề xuất chờ xác nhận; badge `"Cần bạn duyệt"` ở Bước 3 không đổi sau khi gửi; cơ chế đang lệch so với mô tả *Guided Action Builder* trong `three-option-design-sheet.md`.
- **B:** Dòng context màu xám (`.ctx`) khó hiểu và bị lặp câu (`00:22:10`) giữa 2 thẻ liền kề; người dùng có xu hướng tự gõ câu hỏi nhưng chế độ từ khóa không tóm tắt câu trả lời và ẩn nút chia sẻ; badge `"Cần bạn duyệt"` ở Bước 3 chưa đổi sau khi gửi.
- **C:** Trạng thái gửi chưa thể hiện rõ gửi bao nhiêu trên tổng số task; sửa xong trạng thái chưa cập nhật rõ (`saveReportEdit` chỉ `alert`, số đếm `2/1/0` và timeline Bước 3 không đổi); `resetAll()` chưa khôi phục sạch; fixture mới có 4 câu rút gọn.

---

## Bản 2 — Võ Thị Phương Nhung (`2A202603918`)

- **Vai trò:** Phụ trách Option A — kiểm thử chéo **Option B & Option C** (và rà lại Option A).
- **Trạng thái:** **Bản nháp đã điền từ kết quả kiểm thử trình duyệt — chờ Nhung rà lại và xác nhận.**

### Kết quả 7 tiêu chí

| # | Tiêu chí | Option A (`option-a.html`) | Option B (`option-b.html`) | Option C (`option-c.html`) |
|---|---|---|---|---|
| 1 | Hiểu điểm bắt đầu | **Đạt.** Màn hình 1 nêu rõ số mục trợ lý soạn nháp và nút `"Rà soát biên bản nháp"`. | **Đạt.** Tình huống tin nhắn của Nhung rất rõ ngữ cảnh để bắt đầu tra cứu. | **Đạt.** Rõ bối cảnh cuộc họp và nút `"Xem danh sách công việc"`. |
| 2 | Biết AI đang làm gì | **Đạt.** Có nhãn độ tin cậy và khung vàng cảnh báo cho 3 mục cần kiểm tra kỹ. | **Đạt.** Trả rõ trạng thái `"Tìm thấy"`, `"Bản ghi không nói rõ"`, `"Không có"` hoặc `"Kết quả theo từ khóa"`. | **Đạt một phần.** Phân nhóm cần xử lý / đã đủ thông tin, nhưng nút trên thẻ đã đủ thông tin vẫn ghi `"Xử lý thông tin chưa rõ"`. |
| 3 | Xem được evidence | **Đạt.** Bấm `"Xem câu gốc"` hiện trích dẫn nguyên văn và tô sáng đúng dòng ở bản chép lời bên phải. | **Đạt.** Xem được câu gốc kèm mốc thời gian, nhảy tới bản chép lời và lọc theo người nói/loại. | **Chưa đầy đủ.** Chỉ có 1 câu trích dẫn ngắn cố định, thiếu mốc thời gian và không mở được toàn bộ bản chép lời. |
| 4 | Sửa được kết quả | **Đạt.** Sửa được tóm tắt, quyết định, đầu việc và thêm mục trợ lý bỏ sót. | **Đạt (bước chia sẻ).** Sửa được người nhận và lời nhắn trước khi gửi. | **Lỗi.** Sửa `"Chuẩn bị báo cáo tiến độ"` không cập nhật lên thẻ; sửa `"Kiểm tra bản mẫu"` giữ nguyên mô tả cũ và không cập nhật tên owner nếu đổi. |
| 5 | Hủy hoặc hoàn tác | **Đạt.** `Hủy sửa`, `Bỏ` → `Hoàn tác`, `Hủy` gửi và `Hoàn tác` sau khi gửi đều hoạt động. | **Đạt một phần.** Có `Quay lại tra cứu`, `Hủy` và `Hoàn tác` sau gửi; nút `Hủy` ở Bước 3 chỉ hiện thông báo, chưa thoát bước duyệt. | **Lỗi một phần.** `"Bỏ đề xuất"` trên task 1 chỉ hiện `alert` thay vì chuyển trạng thái bỏ/khôi phục; `Hoàn tác` không đồng bộ Bước 2 và Timeline. |
| 6 | Biết trạng thái hiện tại | **Đạt phần lớn.** Thanh tiến độ `0/6` → `6/6` rõ ràng; badge `"Cần bạn duyệt"` ở Bước 3 chưa đổi sau khi gửi. | **Đạt phần lớn.** Bộ đếm đoạn lọc và timeline Bước 3 rõ; badge `"Cần bạn duyệt"` ở Bước 3 chưa đổi sau khi gửi. | **Lỗi.** Các số tổng quan (`2 / 1 / 0`) không đổi sau khi thao tác; chưa rõ gửi bao nhiêu trên tổng số task; timeline Bước 3 đứng yên sau khi gửi. |
| 7 | Reset về trạng thái ban đầu | **Đạt.** Đưa toàn bộ mục, tóm tắt và màn hình về trạng thái ban đầu. | **Đạt.** Xóa câu hỏi, kết quả, đưa trình phát về `00:00:00` và bộ lọc về `18/18`. | **Không đạt.** Không reset thẻ `"Cập nhật tài liệu dự án"` đã sửa và không gỡ trạng thái `"Đã bỏ qua đề xuất"`. |

### Lỗi đã quan sát riêng (Bản của Nhung)

- **A:** Mục `k4` quy đổi `"hôm nay"` thành `02/12` dễ làm người dùng hiểu nhầm đã chốt hạn — cần nhấn mạnh rõ đây chỉ là đề xuất; badge Bước 3 sau khi gửi vẫn ghi `"Cần bạn duyệt"`.
- **B:** Dòng context màu xám (`.ctx`) không có nhãn phân biệt nên khó hiểu và bị lặp câu giữa 2 thẻ; khi tự gõ câu hỏi không khớp mẫu gợi ý, hệ thống chuyển sang chế độ từ khóa, không tóm tắt câu trả lời và ẩn nút chia sẻ câu trả lời.
- **C:** Bước gửi chưa cho biết đang gửi bao nhiêu trên tổng số 3 task; sửa xong trạng thái thẻ và 3 ô tổng quan không cập nhật rõ; nút `"Bỏ đề xuất"` giữa các thẻ hoạt động không đồng nhất; `Reset` không khôi phục sạch.

---

## Bản 3 — Chu Mai Hồng (`2A202603377`)

- **Vai trò:** Phụ trách Option B — kiểm thử chéo **Option A & Option C** (và rà lại Option B).
- **Trạng thái:** **Bản nháp đã điền từ kết quả kiểm thử trình duyệt — chờ Hồng rà lại và xác nhận.**

### Kết quả 7 tiêu chí

| # | Tiêu chí | Option A (`option-a.html`) | Option B (`option-b.html`) | Option C (`option-c.html`) |
|---|---|---|---|---|
| 1 | Hiểu điểm bắt đầu | **Đạt.** Rõ bối cảnh cuộc họp, thông báo chưa gửi và nút bắt đầu rà soát. | **Đạt.** Rõ tình huống cần tra cứu và nút `"Bắt đầu tra cứu"`. | **Đạt.** Rõ bối cảnh, 4 câu trích dẫn mẫu và nút xem danh sách công việc. |
| 2 | Biết AI đang làm gì | **Đạt.** Giải thích rõ lý do cảnh báo và mức độ tin cậy của từng mục. | **Đạt.** Nêu rõ chỉ trích dẫn từ bản ghi, không tự đoán khi thiếu thông tin. | **Đạt một phần.** Có độ tin cậy và phân nhóm, nhưng nhãn nút trên thẻ `"Cập nhật tài liệu dự án"` chưa khớp trạng thái đã đủ thông tin. |
| 3 | Xem được evidence | **Đạt.** Mở được câu gốc kèm timestamp và tô sáng đồng bộ trong bản chép lời. | **Đạt.** Trích dẫn kèm timestamp, trình phát mô phỏng, mục lục 5 chủ đề và bộ lọc. | **Chưa đầy đủ.** Thiếu timestamp và thiếu bản chép lời đầy đủ để đối chiếu như A và B. |
| 4 | Sửa được kết quả | **Đạt.** Sửa được nội dung, owner, deadline và thêm mục bị sót. | **Đạt (bước chia sẻ).** Chỉnh được người nhận và lời nhắn chia sẻ, preview đổi ngay. | **Lỗi.** Sửa `"Chuẩn bị báo cáo tiến độ"` chỉ báo `alert` mà không đổi thẻ; sửa `"Kiểm tra bản mẫu"` bị lặp pill `"Sẵn sàng xác nhận"` nếu lưu nhiều lần. |
| 5 | Hủy hoặc hoàn tác | **Đạt.** Có đầy đủ `Hủy sửa`, `Bỏ` → `Hoàn tác`, `Hủy` gửi và `Hoàn tác` sau khi gửi. | **Đạt một phần.** Có `Quay lại tra cứu`, `Hủy` và `Hoàn tác` sau gửi; `Hủy` ở Bước 3 chưa đóng khung duyệt. | **Lỗi một phần.** `"Bỏ đề xuất"` ở task 1 không đổi giao diện thẻ; `Hoàn tác` sau gửi chỉ đổi dòng thông báo. |
| 6 | Biết trạng thái hiện tại | **Đạt phần lớn.** Bộ đếm `X/6` và timeline rõ; badge `"Cần bạn duyệt"` ở Bước 3 chưa đổi sau khi gửi. | **Đạt phần lớn.** Thanh phát, số đoạn đang lọc và timeline rõ; badge `"Cần bạn duyệt"` ở Bước 3 chưa đổi sau khi gửi. | **Lỗi.** Số đếm `2 / 1 / 0` và badge `"2 việc cần xử lý"` cố định không đổi; chưa rõ gửi bao nhiêu trên tổng số task; timeline Bước 3 không đổi sau gửi. |
| 7 | Reset về trạng thái ban đầu | **Đạt.** Khôi phục toàn bộ trạng thái về ban đầu sạch sẽ. | **Đạt.** Khôi phục tìm kiếm, trình phát, bộ lọc và quay về Bước 1. | **Không đạt.** Không reset thẻ `"Cập nhật tài liệu dự án"` đã sửa, trạng thái đã bỏ đề xuất và nội dung form. |

### Lỗi đã quan sát riêng (Bản của Hồng)

- **A:** `"hôm nay"` được quy đổi thành `02/12` cần làm rõ hơn đây chỉ là đề xuất chờ xác nhận; badge `"Cần bạn duyệt"` ở Bước 3 không tự đổi thành đã gửi; cần đối chiếu lại cơ chế với `three-option-design-sheet.md`.
- **B:** Dòng context màu xám (`.ctx`) khó hiểu với người đọc mới và có đoạn bị lặp giữa 2 thẻ; người dùng hay tự gõ câu hỏi nhưng kết quả từ khóa chưa tóm tắt và bị ẩn nút chia sẻ câu trả lời; badge Bước 3 chưa cập nhật sau khi gửi.
- **C:** Trạng thái gửi chưa thể hiện rõ gửi bao nhiêu trên tổng số task; sửa xong trạng thái chưa cập nhật rõ trên thẻ, ô tổng quan và timeline; `Reset` chưa đưa toàn bộ các thẻ về trạng thái ban đầu; bản ghi chưa đồng bộ 18 đoạn như A và B.

> **Lưu ý checklist:** Sau khi Nhung và Hồng tự đọc lại/xác nhận phần của mình, 2 bạn đánh dấu `[x]` vào mục kiểm tra chéo tương ứng và mục *"Cả nhóm kiểm thử chéo A/B/C trước khi mời tester"* trong `member-completion-checklist.md`.
