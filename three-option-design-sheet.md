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

| Tiêu chí | Option A — Guided Action Builder | Option B — Resolution Workspace | Option C — Follow-through Coordinator |
|---|---|---|---|
| Solution Mechanism | Người dùng chọn đoạn transcript và yêu cầu AI trích xuất từng phần. | AI tạo bản nháp decisions/tasks để người dùng xử lý các điểm mơ hồ trong workspace. | AI tạo Action Queue, phát hiện task thiếu owner/deadline và đề xuất hành động xác nhận/theo dõi. |
| User Action | Chọn đoạn, gọi AI, kiểm tra và chấp nhận từng mục. | Rà soát bản nháp, sửa trường, giải quyết owner/deadline chưa rõ và chốt danh sách. | Xem cảnh báo/evidence, chọn Ask group/Edit/Mark unresolved, rồi duyệt hoặc hủy hành động gửi. |
| AI Action | Chỉ trả gợi ý khi được gọi; không tự ghi vào danh sách. | Tạo bản nháp có thể chỉnh sửa; đánh dấu trường cần xác nhận; không gửi/chia sẻ. | Phát hiện rủi ro follow-through, soạn yêu cầu xác nhận và chuẩn bị theo dõi; không tự gửi khi chưa duyệt. |
| Trigger | Người dùng bấm gọi trên đoạn đã chọn. | Người dùng bấm “Tạo bản nháp”. | Hệ thống tự phân tích sau khi transcript được nạp. |
| Primary Trade-off | Kiểm soát cao nhưng nhiều thao tác và có thể bỏ sót đoạn chưa chọn. | Cân bằng tốc độ và kiểm soát nhưng cần rà soát nhiều điểm mơ hồ. | Tác động trực tiếp đến xác nhận và theo dõi task, nhưng cần kiểm tra kỹ trước khi gửi nhầm owner/deadline. |

## Distance Check

- Option A khác Option B ở chỗ: A chỉ sinh gợi ý theo từng đoạn khi người dùng chủ động gọi; B sinh một bản nháp tổng hợp để người dùng xử lý các điểm mơ hồ trong workspace.
- Option B khác Option C ở chỗ: B dừng ở việc giúp người dùng chốt bản nháp; C tiếp tục chuẩn bị hành động xác nhận và theo dõi task sau khi phát hiện rủi ro follow-through.
- Option A khác Option C ở chỗ: A để người dùng quyết định phạm vi trích xuất trước khi AI làm; C tự phát hiện rủi ro trong Action Queue và đề xuất tác động tiếp theo, nhưng vẫn yêu cầu người dùng duyệt.

## Human–AI Decision Table

| Trụ cột | Option A — Guided Action Builder | Option B — Resolution Workspace | Option C — Follow-through Coordinator |
|---|---|---|---|
| Expectation | Nhãn rõ “AI chỉ phân tích đoạn bạn chọn khi được gọi; không tự lưu”. | Thông báo “AI tạo bản nháp từ transcript; bạn cần rà soát trước khi chốt”. | Thông báo “AI tự phát hiện đề xuất; có thể bỏ sót hoặc gán sai owner/deadline; chưa chia sẻ cho nhóm”. |
| Role & Agency | AI **Ask** bằng thao tác gọi; người dùng quyết định phạm vi và chấp nhận từng mục. | AI **Ask** qua bản nháp; người dùng sửa và quyết định mục nào được giữ. | AI được **Act** ở bước tạo đề xuất rủi ro thấp; **Ask** trước khi lưu/chia sẻ; không tự gửi thông báo. |
| Evidence & Uncertainty | Mỗi gợi ý trỏ về đoạn transcript đã chọn; mục thiếu dữ liệu có nhãn “Chưa đủ căn cứ”. | Mỗi trường có đoạn nguồn; bản nháp đánh dấu “Cần xác nhận” cho owner/deadline không rõ. | Hiển thị confidence/cảnh báo, đoạn nguồn và lý do đề xuất; mục không có nguồn bị gắn “Không xác định”. |
| Control & Recovery | Người dùng Edit/Reject từng gợi ý, Undo thao tác chấp nhận và quay về transcript. | Edit trực tiếp, Reject mục, Undo phiên chỉnh sửa, bỏ bản nháp để làm thủ công. | Preview bắt buộc, Approve/Reject từng mục, Stop nếu đang phân tích, Undo bản chốt, fallback tải danh sách trống để nhập tay. |

## Phân công thành viên

- Option A — Guided Action Builder: TODO — thành viên phụ trách xác nhận.
- Option B — Resolution Workspace: TODO — thành viên phụ trách xác nhận.
- Option C — Follow-through Coordinator: Phạm Việt Hưng (`2A202603370`).

## Công cụ prototype

- Đề xuất: HTML/CSS/JS tĩnh để chạy nhanh, không cần API thật.
- Trạng thái nhóm: TODO — xác nhận công cụ cuối cùng.

## GATE 2 và GATE 3

- **Gate 2:** Đạt về mặt thiết kế sơ bộ: ba option cùng task/outcome nhưng khác cơ chế và mức tự trị. Cần nhóm xác nhận trước khi build.
- **Gate 3:** Đạt về mặt thiết kế sơ bộ: mỗi option có Expectation, Agency, Evidence và Recovery. Cần nhóm rà soát risk/copy trước khi build.
