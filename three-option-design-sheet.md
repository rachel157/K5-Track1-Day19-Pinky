# Three Option Design Sheet

## Hypothesis Problem (kế thừa ngày 17)

> Với người chủ trì hoặc người chịu trách nhiệm tổng hợp sau các cuộc họp online có nhiều quyết định và đầu việc, việc chuyển nội dung cuộc họp thành danh sách hành động rõ ràng là khó và tốn thời gian vì thông tin được nói rải rác và phải ghi chép thủ công; điều này có thể khiến biên bản thiếu hoặc sai, thành viên không rõ trách nhiệm và một số việc bị chậm hoặc bỏ sót.

## Solution Parking Lot (kế thừa ngày 17)

| # | Hướng giải quyết | AI / Không AI |
|---|---|---|
| 1 | AI phân tích recording/transcript để sinh biên bản, quyết định, owner, deadline | AI |
| 2 | Template biên bản bắt buộc các trường: quyết định, đầu việc, owner, deadline, trạng thái | Không AI |
| 3 | Checklist xác nhận đầu việc gửi cho từng thành viên sau họp, người tham dự cùng bổ sung | Không AI |
| 4 | Tích hợp đồng bộ đầu việc từ cuộc họp vào công cụ quản lý công việc/lịch hiện có | Không AI |
| 5 | Cơ chế nhắc việc theo deadline và yêu cầu người phụ trách xác nhận | Không AI |
| 6 | Đánh dấu quyết định/đầu việc ngay trong lúc họp (bằng shortcut hoặc tag) | Không AI |

## Option A — Biên bản nháp có kiểm chứng (Võ Thị Phương Nhung — 2A202603918)

### Cơ chế

Ngay sau cuộc họp, trợ lý tự động chép lời và soạn sẵn một **biên bản nháp đầy đủ** gồm tóm tắt, quyết định và đầu việc; mỗi mục đều gắn kèm câu gốc, mốc thời gian, mức độ tin cậy và cờ cảnh báo viền vàng cho phần thiếu người phụ trách hoặc hạn chưa rõ. Người dùng phải chủ động đối chiếu câu gốc và rà soát (Duyệt / Sửa / Bỏ / Thêm mục bị sót) toàn bộ các mục trước khi được mở khóa bước xem trước và duyệt gửi tin nhắn biên bản vào nhóm chat.

### Luồng tương tác

```text
Common Context (Tổng quan biên bản nháp đã chuẩn bị)
→ Rà soát biên bản (Tóm tắt, Quyết định, Đầu việc kèm bảng Bản chép lời)
→ Mở câu gốc / tô sáng đoạn tương ứng trong bản chép lời
→ Duyệt, Sửa, Bỏ hoặc Thêm mục trợ lý bỏ sót (bắt buộc rà soát đủ 100% mục)
→ Xem trước tin nhắn nhóm chat
→ Duyệt và gửi / Quay lại sửa / Hủy / Hoàn tác sau khi gửi
```

### AI Action

- Chép lời 18 đoạn transcript và soạn nháp 4 ý tóm tắt, 2 quyết định, 4 đầu việc kèm độ tin cậy.
- Gắn liên kết câu gốc + mốc thời gian cho từng mục để người dùng đối chiếu nhanh.
- Gắn cờ cảnh báo viền vàng cho mục thiếu owner (`k1`), hạn mơ hồ (`k1`, `k3`) hoặc hạn đề xuất quy đổi từ từ tương đối (`k4`: `"hôm nay"` → đề xuất `02/12`, chờ xác nhận).
- Không tự gán owner khi bản ghi không nói rõ, không tự đổi `"trước cuối tuần"` thành ngày cụ thể, và không tự gửi tin nhắn vào nhóm chat khi người dùng chưa duyệt hết.

### User Action

- Xem tổng quan số mục nháp và số mục cần kiểm tra kỹ.
- Bấm `Xem câu gốc` để kiểm tra câu nguyên văn và vị trí tô sáng trong bản chép lời bên cạnh.
- Sửa tóm tắt, sửa nội dung/owner/deadline (định dạng `dd/mm`), bỏ mục không phù hợp, hoàn tác quyết định đã bấm, hoặc thêm mục trợ lý bỏ sót (`+ Thêm mục trợ lý bỏ sót`).
- Kiểm tra bản xem trước tin nhắn nhóm chat rồi bấm `Duyệt và gửi vào nhóm`, `Quay lại sửa`, `Hủy` hoặc `Hoàn tác`.

### Impact trực tiếp

Giảm đáng kể công sức tổng hợp biên bản ngay sau họp (capture), đồng thời ngăn lỗi giao sai người hoặc bỏ sót đầu việc nhờ cổng bắt buộc rà soát từng mục kèm câu gốc trước khi gửi.

### Primary Trade-off

Đảm bảo độ chính xác cao của biên bản trước khi phát hành, nhưng tốn công rà soát từng mục (phải xử lý đủ tất cả mục mới mở nút xem trước) và dừng ở bước gửi biên bản vào nhóm chat chứ chưa tự theo dõi xác nhận từng đầu việc sau đó.

### Critical Interaction cần prototype

Sau khi mở biên bản nháp, người dùng gặp 3 mục bị gắn cờ vàng (thiếu owner ở báo cáo tiến độ, thiếu hạn cụ thể ở kiểm tra bản mẫu, và hạn đề xuất `02/12` quy đổi từ `"hôm nay"`). Người dùng phải mở câu gốc để kiểm chứng, chọn sửa/duyệt/bỏ từng mục, có thể thêm việc bị sót, rồi kiểm tra bản xem trước tin nhắn trước khi duyệt gửi.

## Option A — Critical Interaction Specification

### Tình huống

Cuộc họp kiểm tra tiến độ 60 phút vừa kết thúc. Người ghi biên bản cần gửi bản tóm tắt quyết định và đầu việc vào nhóm chat nhưng không muốn nghe lại cả bản ghi và không muốn gửi nhầm người phụ trách hay hạn hoàn thành.

### Luồng bắt buộc

```text
Common Context
→ Rà soát biên bản nháp (bắt buộc duyệt/sửa/bỏ toàn bộ mục)
→ Xem câu gốc & tô sáng bản chép lời
→ Edit / Reject / Undo / Thêm mục bị sót
→ Xem trước tin nhắn nhóm chat
→ Duyệt và gửi vào nhóm / Quay lại sửa / Hủy
→ Hoàn tác nếu đã duyệt gửi mô phỏng
```

### AI được phép

- Tự động soạn nháp tóm tắt, quyết định, đầu việc kèm câu gốc, mốc thời gian và độ tin cậy.
- Gắn cờ cảnh báo các mục thiếu thông tin hoặc đề xuất quy đổi ngày tương đối (ghi rõ chỉ là đề xuất cần xác nhận).
- Tạo bản xem trước tin nhắn nhóm chat theo đúng các mục người dùng đã rà soát.

### AI không được phép

- Tự gán người phụ trách khi bản ghi không nói rõ (ví dụ: không gán Hồng chỉ vì câu `"Lần trước Hồng làm"`).
- Tự biến `"trước cuối tuần"` thành một ngày cụ thể.
- Tự gửi tin nhắn biên bản vào nhóm chat khi người dùng chưa rà soát xong và chưa bấm duyệt gửi.

### Kết quả và impact trực tiếp

Người dùng có một tin nhắn biên bản đã được kiểm chứng từng mục, gắn mốc thời gian đối chiếu và đánh dấu rõ những mục còn thiếu để nhóm trả lời bổ sung ngay trong chat.

### Recovery bắt buộc

- **Edit:** sửa tóm tắt, nội dung quyết định/đầu việc, người phụ trách, hạn hoàn thành.
- **Reject (Bỏ):** loại bỏ mục đề xuất sai khỏi biên bản.
- **Undo (Hoàn tác):** khôi phục lại trạng thái chờ duyệt của từng mục ở Bước 2 và hoàn tác lệnh gửi mô phỏng ở Bước 3.
- **Cancel (Hủy):** hủy gửi ở Bước 3 mà vẫn giữ nguyên bản nháp đã rà soát.
- **Manual fallback:** tự thêm mục trợ lý bỏ sót (`+ Thêm mục trợ lý bỏ sót`) kèm tùy chọn gắn câu gốc.

## Option B — Resolution Workspace (Chu Mai Hồng — 2A202603377)

### Cơ chế

Người dùng chủ động hỏi hoặc tìm kiếm trong transcript. Workspace trả về câu trả lời chỉ dựa trên đoạn transcript có thể truy nguyên, kèm người nói và mốc thời gian. Khi bản ghi không nêu rõ hoặc không có thông tin, hệ thống hiển thị trạng thái không rõ/không tìm thấy thay vì tự suy đoán. Người dùng có thể chuẩn bị một đoạn trích để chia sẻ nhưng phải duyệt trước; Option B dừng ở retrieval và chia sẻ evidence, không tự biến kết quả thành follow-through task.

### Luồng tương tác

```text
Common Context
→ Người dùng nhập câu hỏi/chọn câu gợi ý hoặc từ khóa
→ Workspace trả kết quả và đoạn nguồn kèm timestamp
→ Người dùng kiểm tra câu gốc/mục lục/bộ lọc
→ Chia sẻ đoạn trích hoặc quay lại tra cứu
→ Người dùng duyệt/hủy/hoàn tác chia sẻ mô phỏng
```

### AI Action

- Tìm các đoạn transcript liên quan đến câu hỏi hoặc từ khóa.
- Trả lời bằng đoạn nguồn, người nói và mốc thời gian.
- Gắn nhãn `Bản ghi không nói rõ`, `Không có trong bản ghi` hoặc kết quả theo từ khóa khi chưa đủ căn cứ tóm tắt.
- Chuẩn bị preview chia sẻ; không tự gửi khi chưa được người dùng duyệt.

### User Action

- Chọn câu hỏi gợi ý hoặc tự nhập câu hỏi/từ khóa.
- Đọc câu trả lời, đoạn trích, timestamp và ngữ cảnh lân cận.
- Dùng mục lục, bộ lọc hoặc chuyển tới đúng đoạn trong transcript để kiểm tra.
- Chọn đoạn/câu trả lời cần chia sẻ, sửa lời nhắn/người nhận, rồi duyệt hoặc hủy.

### Impact trực tiếp

Giảm thời gian tua lại bản ghi dài hoặc hỏi lại đồng đội khi cần biết ai đã nói gì và nói ở thời điểm nào. Evidence được giữ cạnh kết quả để người dùng tự kiểm tra.

### Primary Trade-off

Tra cứu nhanh và có căn cứ hơn, nhưng không thể giải quyết một owner/deadline chưa từng được nói rõ trong cuộc họp. Người dùng vẫn phải tự chốt follow-through ở bước sau.

### Critical Interaction cần prototype

Người dùng nhận tin nhắn hỏi ai phụ trách báo cáo tiến độ. Họ tra cứu câu hỏi đó, kiểm tra các đoạn liên quan và timestamp; vì transcript chỉ nói “lần trước Hồng làm, tuần này để xem lại”, hệ thống phải báo không rõ thay vì gán owner. Người dùng có thể chia sẻ đoạn evidence để nhờ nhóm xác nhận, nhưng phải duyệt trước.

## Option B — Critical Interaction Specification

### Tình huống

Hai ngày sau cuộc họp, người dùng cần tìm lại người phụ trách báo cáo tiến độ trong bản ghi dài 60 phút. Transcript có task và deadline tương đối nhưng không giao rõ owner cho báo cáo; một số task khác có owner/deadline rõ để đối chiếu.

### Luồng bắt buộc

```text
Common Context
→ Context → Lookup
→ Search/question hoặc câu gợi ý
→ Kết quả có answer status + evidence + timestamp
→ Người dùng mở đúng đoạn trong transcript
→ Share preview nếu cần
→ Approve / Cancel
→ Undo nếu đã duyệt chia sẻ mô phỏng
```

### AI được phép

- Tìm, lọc, highlight và trích dẫn đoạn transcript.
- Hiển thị người nói, timestamp, ngữ cảnh lân cận và trạng thái độ rõ ràng.
- Nói rõ `không rõ` hoặc `không có trong bản ghi` khi thiếu căn cứ.
- Soạn preview chia sẻ, nhưng chờ người dùng duyệt.

### AI không được phép

- Tự gán owner khi transcript không nêu rõ.
- Biến “trước cuối tuần” thành một ngày cụ thể.
- Khẳng định một thông tin vắng mặt trong bản ghi.
- Tự gửi tin nhắn hoặc biến kết quả tra cứu thành task follow-through.

### Kết quả và impact trực tiếp

Người dùng nhận được câu trả lời có thể kiểm tra bằng câu gốc và timestamp, hoặc trạng thái không rõ/không tìm thấy. Nếu cần, họ có một preview đoạn trích để tự duyệt chia sẻ mô phỏng.

### Recovery bắt buộc

- **Refine:** sửa câu hỏi hoặc thử từ khóa khác.
- **Navigate:** chọn mục lục, bộ lọc hoặc mở trực tiếp đoạn transcript.
- **Edit:** sửa người nhận/lời nhắn trong preview.
- **Cancel:** hủy chia sẻ trước khi duyệt.
- **Undo:** hoàn tác trạng thái đã gửi trong mô phỏng.
- **Manual fallback:** tự đọc transcript và hỏi nhóm khi bản ghi không đủ thông tin.

## Option C — Follow-through Coordinator (Phạm Việt Hưng — 2A202603370)

### Cơ chế

AI biến transcript thành Action Queue, phát hiện task thiếu owner/deadline hoặc có mâu thuẫn, rồi đề xuất các bước follow-through. Người dùng giám sát và duyệt trước khi AI gửi yêu cầu xác nhận hoặc chuẩn bị nhắc deadline.

### Luồng tương tác

```text
Transcript
→ AI tạo Action Queue
→ AI phát hiện task thiếu owner/deadline
→ Người dùng xem bằng chứng và đề xuất xử lý
→ Người dùng duyệt/sửa/hủy hành động
→ Gửi task cho owner xác nhận
→ Theo dõi trạng thái xác nhận
```

### AI Action

- Trích xuất decisions/tasks/owners/deadlines.
- Phát hiện task thiếu owner, deadline chưa rõ hoặc dữ liệu mâu thuẫn.
- Đề xuất gửi owner xác nhận, hỏi lại nhóm hoặc đánh dấu cần xử lý thủ công.
- Chuẩn bị nội dung thông báo và nhắc deadline nhưng không tự gửi khi chưa được duyệt.

### User Action

- Kiểm tra bằng chứng transcript.
- Chọn cách xử lý cảnh báo.
- Sửa nội dung task, owner hoặc deadline.
- Duyệt, hủy hoặc chỉnh nội dung trước khi gửi.
- Chọn task đưa vào theo dõi.

### Impact trực tiếp

Đưa task từ trạng thái “được nói trong cuộc họp” sang trạng thái “đã gửi xác nhận/đang theo dõi”, giúp giảm nguy cơ quên việc hoặc giao sai người.

### Primary Trade-off

Giảm việc theo dõi thủ công và tác động trực tiếp đến tiến độ, nhưng cần kiểm tra kỹ trước khi gửi nhầm owner, deadline hoặc lời nhắc.

### Critical Interaction cần prototype

AI phát hiện một task thiếu owner và deadline tương đối. Người dùng phải xem evidence, chọn hành động xử lý, chỉnh nội dung nếu cần và duyệt hoặc hủy việc gửi yêu cầu xác nhận.

## Option C — Critical Interaction Specification

### Tình huống

Sau khi phân tích transcript, AI phát hiện Task 1 chưa có owner và deadline “trước cuối tuần” chưa đủ cụ thể. Người dùng phải xử lý cảnh báo trước khi gửi yêu cầu xác nhận.

### Luồng bắt buộc

```text
Transcript
→ AI tạo Action Queue
→ AI phát hiện task thiếu owner/deadline
→ Người dùng mở evidence
→ Người dùng chọn cách xử lý
→ Người dùng xem trước nội dung gửi
→ Approve / Edit / Cancel
→ Task chuyển sang Waiting for owner confirmation
```

### Các lựa chọn xử lý của người dùng

1. **Ask group:** gửi câu hỏi cho nhóm để xác nhận owner hoặc deadline.
2. **Edit manually:** người dùng tự sửa task, owner hoặc deadline.
3. **Mark unresolved:** giữ task ở trạng thái cần xử lý thủ công, chưa gửi.

### AI được phép

- Tự phát hiện task có owner/deadline chưa rõ.
- Đề xuất cách xử lý.
- Hiển thị đoạn transcript làm evidence.
- Gắn nhãn độ tin cậy/cảnh báo.
- Soạn nháp yêu cầu xác nhận, nhưng chưa gửi.

### AI không được phép

- Tự đoán owner khi transcript không nêu rõ.
- Tự biến “trước cuối tuần” thành một ngày cụ thể.
- Tự gửi tin nhắn cho nhóm hoặc owner.
- Tự đặt reminder trước khi người dùng duyệt.

### Kết quả và impact trực tiếp

Sau khi người dùng duyệt, task được đưa sang trạng thái **Waiting for owner confirmation**. Người dùng thấy rõ task nào đã có đủ thông tin, task nào đang chờ xác nhận và ai cần hành động tiếp theo.

### Recovery bắt buộc

- **Edit:** sửa task, owner hoặc deadline.
- **Reject:** bỏ đề xuất của AI.
- **Cancel:** hủy trước khi gửi.
- **Undo:** quay lại trạng thái trước khi duyệt nếu prototype mô phỏng được.
- **Manual fallback:** tạo hoặc chỉnh task thủ công khi AI không đủ căn cứ.

## 70% Invariants — Common Contract

Ba option bắt buộc giữ nguyên các yếu tố dưới đây để người dùng so sánh cơ chế, không bị phân tâm bởi bối cảnh khác nhau.

- **Target User:** Người chủ trì hoặc người được phân công tổng hợp biên bản và theo dõi đầu việc sau họp.
- **Situation:** Cuộc họp online kiểm tra tiến độ vừa kết thúc, có nhiều quyết định và đầu việc rải rác.
- **Task:** Xác nhận quyết định, đầu việc, owner và deadline; xử lý thông tin chưa rõ; gửi yêu cầu xác nhận cho người phụ trách.
- **Desired Outcome:** Một Action Queue có thể sử dụng ngay, có owner/deadline rõ, được người dùng kiểm tra và xác nhận trước khi chia sẻ.
- **Content / Data Fixture:** Dùng chung transcript mô phỏng bên dưới cho cả A/B/C.

### Common Transcript Fixture (synthetic)

**Cuộc họp:** Weekly Project Check-in  
**Thời lượng:** 60 phút  
**Người tham dự:** Hưng, Nhung, Hồng và một thành viên nhóm trưởng

> **Hưng:** Phần báo cáo tiến độ tuần này cần hoàn thành trước cuối tuần.  
> **Hồng:** Mình sẽ cập nhật tài liệu dự án trước ngày 05/12.  
> **Nhung:** Phần prototype thì để mình kiểm tra sau.  
> **Hưng:** Được, vậy mọi người tự theo dõi phần của mình nhé.

### Các điểm cần giữ nguyên khi dựng prototype

- **Task 1:** Chuẩn bị báo cáo tiến độ.
- **Owner Task 1:** Chưa xác định.
- **Deadline Task 1:** “Trước cuối tuần”, chưa phải ngày cụ thể.
- **Task 2:** Cập nhật tài liệu dự án.
- **Owner Task 2:** Chu Mai Hồng.
- **Deadline Task 2:** 05/12.
- **Task 3:** Kiểm tra prototype.
- **Owner Task 3:** Võ Thị Phương Nhung.
- **Deadline Task 3:** Chưa xác định.
- **Decision:** Nhóm cần chuyển các nội dung trên thành danh sách hành động sau cuộc họp.
- **Điểm AI phải cảnh báo:** Không được tự đoán owner hoặc biến “trước cuối tuần” thành ngày cụ thể.

> Đây là dữ liệu synthetic/canned output chỉ dùng để kiểm thử prototype, không phải bằng chứng phỏng vấn hay hành vi người dùng thật.

## 30% Variables across A/B/C

| Tiêu chí | Option A — Biên bản nháp có kiểm chứng | Option B — Resolution Workspace | Option C — Follow-through Coordinator |
|---|---|---|---|
| Solution Mechanism | AI soạn sẵn toàn bộ biên bản nháp kèm câu gốc và cờ cảnh báo; người dùng phải rà soát từng mục trước khi gửi tin nhắn nhóm. | Người dùng hỏi/tìm trong transcript; workspace trả đoạn nguồn, timestamp và trạng thái rõ/không rõ để người dùng quyết định có chia sẻ. | AI tạo Action Queue, phát hiện task thiếu owner/deadline và đề xuất hành động xác nhận/theo dõi từng task sau họp. |
| User Action | Mở câu gốc đối chiếu bản chép lời, Duyệt/Sửa/Bỏ/Thêm mục bị sót, kiểm tra bản xem trước tin nhắn nhóm rồi duyệt gửi. | Nhập câu hỏi hoặc chọn gợi ý, kiểm tra evidence/timestamp, điều hướng transcript, chỉnh preview rồi duyệt/hủy chia sẻ. | Xem cảnh báo/evidence, chọn Hỏi nhóm/Sửa thủ công/Để xử lý sau, duyệt gửi yêu cầu xác nhận và theo dõi tiến độ trên tổng số task. |
| AI Action | Tự soạn nháp tóm tắt, quyết định, đầu việc kèm câu gốc và cảnh báo; không tự gán owner thiếu, không tự gửi khi chưa duyệt đủ. | Tìm/trích dẫn đoạn liên quan, nói rõ khi không đủ căn cứ, chuẩn bị preview; không tự gửi/chốt owner. | Phát hiện rủi ro follow-through, soạn yêu cầu xác nhận và chuẩn bị theo dõi trạng thái từng task; không tự gửi khi chưa duyệt. |
| Trigger | Tự động soạn biên bản nháp ngay khi cuộc họp kết thúc; người dùng bấm rà soát. | Người dùng bắt đầu tra cứu bằng câu hỏi, từ khóa hoặc câu gợi ý. | Hệ thống tự phân tích transcript thành Action Queue ngay sau khi cuộc họp kết thúc. |
| Primary Trade-off | Biên bản đầy đủ và chính xác trước khi gửi, nhưng tốn công rà soát từng mục và dừng ở tin nhắn nhóm chat (chưa theo dõi xác nhận từng task). | Tra cứu nhanh, evidence rõ, nhưng không giải quyết được owner/deadline vốn không được nói trong bản ghi. | Tác động trực tiếp đến xác nhận và theo dõi từng task, nhưng cần kiểm tra kỹ trước khi gửi nhầm owner/deadline. |

## Distance Check

- Option A khác Option B ở chỗ: A tập trung vào **capture ngay sau họp** (AI soạn sẵn biên bản nháp để người dùng rà soát từng mục và phát hành cho nhóm); B tập trung vào **retrieval theo nhu cầu** (người dùng chủ động hỏi/tìm lại trong bản ghi dài và chia sẻ đoạn trích có timestamp).
- Option B khác Option C ở chỗ: B dừng ở **retrieval và chia sẻ evidence có duyệt**; C đi tiếp sang **follow-through** (biến transcript thành Action Queue, phát hiện rủi ro thiếu owner/deadline, gửi yêu cầu xác nhận và theo dõi trạng thái từng đầu việc).
- Option A khác Option C ở chỗ: A dừng ở **đầu ra là một biên bản hoàn chỉnh gửi vào nhóm chat** sau khi người dùng duyệt từng mục; C chuyển sang **điều phối hành động theo dõi từng task riêng lẻ** (chọn xử lý, gửi xác nhận và theo dõi trạng thái `Đang chờ xác nhận` theo từng đầu việc).

## Human–AI Decision Table

| Trụ cột | Option A — Biên bản nháp có kiểm chứng | Option B — Resolution Workspace | Option C — Follow-through Coordinator |
|---|---|---|---|
| Expectation | Thông báo rõ “Trợ lý soạn nháp kèm câu gốc; không tự gán người phụ trách thiếu, không tự đổi ‘cuối tuần’; chưa có gì được gửi khi bạn chưa duyệt”. | Thông báo “AI chỉ trả lời từ transcript, luôn kèm evidence/timestamp; có thể báo không rõ; bạn duyệt trước khi chia sẻ”. | Thông báo “AI tự phát hiện đề xuất công việc và cảnh báo thiếu thông tin; không tự đoán owner/deadline; chưa gửi thông báo nào khi bạn chưa duyệt”. |
| Role & Agency | AI **Act** ở bước chép lời và soạn nháp rủi ro thấp; **Ask** bắt buộc ở từng mục và ở bước gửi tin nhắn nhóm (khóa nút gửi nếu còn mục chưa rà soát). | AI **Ask** qua kết quả tra cứu/preview; người dùng kiểm tra nguồn và quyết định có chia sẻ hay không. | AI được **Act** ở bước tạo Action Queue và phát hiện rủi ro; **Ask** trước khi gửi yêu cầu xác nhận cho owner/nhóm; không tự gửi thông báo. |
| Evidence & Uncertainty | Mỗi mục có độ tin cậy, nút `Xem câu gốc` kèm timestamp và tô sáng bản chép lời; mục thiếu dữ liệu hoặc đề xuất quy đổi ngày có cờ vàng cảnh báo. | Mỗi kết quả có đoạn nguồn, người nói và timestamp; owner/deadline không rõ hoặc vắng mặt được gắn “Không rõ/Không có trong bản ghi”. | Hiển thị độ tin cậy/cảnh báo, câu gốc kèm timestamp và bản chép lời đối chiếu; mục thiếu dữ liệu gắn nhãn “Chưa rõ” và nêu rõ lý do. |
| Control & Recovery | Người dùng Edit/Bỏ/Undo từng mục, thêm mục bị sót thủ công, Quay lại sửa, Hủy gửi hoặc Hoàn tác sau khi gửi mô phỏng; có nút Reset. | Người dùng refine query, mở transcript, Edit preview, Cancel hoặc Undo chia sẻ mô phỏng; có thể hỏi nhóm thủ công; có nút Reset. | Preview bắt buộc, chọn Hỏi nhóm/Sửa/Để xử lý sau, Sửa thông tin trực tiếp, Bỏ đề xuất/Khôi phục, Hủy hoặc Hoàn tác sau gửi; có nút Reset. |

## Phân công thành viên

- Option A — Biên bản nháp có kiểm chứng: Võ Thị Phương Nhung (`2A202603918`).
- Option B — Resolution Workspace: Chu Mai Hồng (`2A202603377`).
- Option C — Follow-through Coordinator: Phạm Việt Hưng (`2A202603370`).

## Công cụ prototype

- **Đã chốt:** HTML/CSS/JS tĩnh (`prototype/option-a.html`, `prototype/option-b.html`, `prototype/option-c.html`), tự chạy trực tiếp trên trình duyệt và host công khai qua GitHub Pages, không cần API thật.

## GATE 2 và GATE 3

- **Gate 2:** Đạt về mặt thiết kế sơ bộ: ba option cùng task/outcome nhưng khác cơ chế và mức tự trị. Cần nhóm xác nhận trước khi build.
- **Gate 3:** Đạt về mặt thiết kế sơ bộ: mỗi option có Expectation, Agency, Evidence và Recovery. Cần nhóm rà soát risk/copy trước khi build.
