# Cập nhật địa chỉ ĐKKD sau sáp nhập địa giới hành chính

> **Nhóm chuyên môn:** Pháp lý Doanh nghiệp & Đăng ký Kinh doanh | **Kho độc lập:** `vbc-official/ent-address-update-merger` | **Giấy phép:** MIT

Hướng dẫn doanh nghiệp rà soát và thực hiện thủ tục cập nhật thông tin địa chỉ trụ sở chính, chi nhánh, văn phòng đại diện trên Giấy chứng nhận ĐKDN khi có nghị quyết sáp nhập tỉnh, huyện, xã.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Cập nhật địa chỉ ĐKKD sau sáp nhập địa giới hành chính** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Địa bàn nơi doanh nghiệp đặt trụ sở vừa có thay đổi tên đơn vị hành chính (phường/xã, quận/huyện, tỉnh/thành phố) theo Nghị quyết sắp xếp đơn vị hành chính.
- Doanh nghiệp cần cập nhật lại địa chỉ trên ĐKKD để đồng bộ với hóa đơn điện tử, chữ ký số, tài khoản ngân hàng và giấy phép con.
- Cần xác định thủ tục cập nhật thông tin đăng ký doanh nghiệp miễn lệ phí do thay đổi địa giới hành chính.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ent-address-update-merger` để thực hiện: Cập nhật địa chỉ ĐKKD sau sáp nhập địa giới hành chính."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Cập nhật địa chỉ ĐKKD sau sáp nhập địa giới hành chính."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Cập nhật địa chỉ ĐKKD sau sáp nhập địa giới hành chính."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Doanh nghiệp số 59/2020/QH14 (Điều 30 về Đăng ký thay đổi nội dung Giấy chứng nhận ĐKDN).
- Nghị quyết của Quốc hội và Ủy ban Thường vụ Quốc hội về việc sắp xếp đơn vị hành chính cấp tỉnh, cấp xã giai đoạn 2025-2026.
- Nghị định hướng dẫn về đăng ký doanh nghiệp hiện hành và các văn bản hướng dẫn của Bộ Tài chính/Cơ quan Thuế về cập nhật địa chỉ theo địa giới hành chính mới.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Giấy chứng nhận ĐKDN hiện tại** | Mã số doanh nghiệp, địa chỉ trụ sở chính và danh sách chi nhánh/VPĐD/địa điểm kinh doanh hiện có. |
| **Tên đơn vị hành chính mới** | Tên phường/xã, tỉnh/thành phố mới chính thức theo Nghị quyết sắp xếp địa giới hành chính đã có hiệu lực. |
| **Danh sách giấy tờ liên quan** | Hóa đơn điện tử đang dùng, chữ ký số, con dấu (nếu có khắc địa chỉ hành chính cũ trên dấu) và giấy phép con. |
| **Thông tin Người đại diện** | Họ tên, CCCD và phương thức ký số nộp hồ sơ trực tuyến. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Giấy chứng nhận ĐKDN hiện tại": "<Mã số doanh nghiệp, địa chỉ trụ sở chính và danh>",
  "Tên đơn vị hành chính mới": "<Tên phường/xã, tỉnh/thành phố mới chính thức the>",
  "Danh sách giấy tờ liên quan": "<Hóa đơn điện tử đang dùng, chữ ký số, con dấu (n>",
  "Thông tin Người đại diện": "<Họ tên, CCCD và phương thức ký số nộp hồ sơ trực>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Đối chiếu địa chỉ cũ và đơn vị hành chính mới
  - Xác định chính xác tên phường/xã, tỉnh/thành phố mới tương ứng với địa chỉ cũ theo Nghị quyết có hiệu lực.
  - Kiểm tra xem việc thay đổi có làm thay đổi cơ quan thuế quản lý trực tiếp hay chỉ cập nhật tên hành chính.

### Bước 2: Soạn hồ sơ thông báo cập nhật địa chỉ
  - Lập Thông báo thay đổi/cập nhật nội dung đăng ký doanh nghiệp (mục cập nhật địa chỉ do thay đổi địa giới hành chính).
  - Chuẩn bị quyết định/biên bản họp nội bộ (nếu cần lưu hồ sơ nội bộ) và văn bản ủy quyền nộp hồ sơ.

### Bước 3: Nộp hồ sơ tại Phòng Đăng ký kinh doanh
  - Nộp hồ sơ trực tuyến qua Cổng thông tin quốc gia về đăng ký doanh nghiệp (lưu ý miễn lệ phí đăng ký thay đổi nếu thuộc trường hợp thay đổi do địa giới hành chính theo quy định).
  - Nhận Giấy chứng nhận ĐKDN mới với địa chỉ hành chính đã cập nhật.

### Bước 4: Đồng bộ con dấu, hóa đơn điện tử và cơ quan thuế
  - Kiểm tra con dấu pháp nhân: nếu con dấu có ghi tên quận/huyện/tỉnh cũ, thực hiện khắc lại dấu mới theo quy chế công ty.
  - Cập nhật địa chỉ mới trên phần mềm hóa đơn điện tử (nộp mẫu 01/ĐKTĐ-HĐĐT nếu cần theo hướng dẫn thuế) và thông báo cập nhật cho ngân hàng, BHXH.

### Bước 5: Cập nhật các giấy phép con và đơn vị phụ thuộc
  - Thực hiện thủ tục cập nhật tương ứng cho Chi nhánh, Văn phòng đại diện, Địa điểm kinh doanh nằm trong vùng sáp nhập.
  - Rà soát và cập nhật địa chỉ trên các giấy phép chuyên ngành (ATTP, PCCC, Giấy phép bán lẻ, Giấy chứng nhận đầu tư IRC).

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Phân biệt hai trường hợp: Cập nhật địa chỉ do thay đổi địa giới hành chính (vị trí vật lý không đổi) khác với Chuyển địa chỉ trụ sở sang địa điểm vật lý mới.
- Giá trị pháp lý của Giấy chứng nhận ĐKDN cũ: Doanh nghiệp tiếp tục được sử dụng Giấy chứng nhận ĐKDN hiện có cho đến khi thực hiện thủ tục cập nhật hoặc kết hợp cập nhật khi thay đổi nội dung khác (trừ trường hợp pháp luật chuyên ngành yêu cầu đồng bộ ngay).
- Hóa đơn điện tử phải thể hiện đúng địa chỉ đã đồng bộ với hệ thống của Cơ quan Thuế tại thời điểm xuất hóa đơn.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Chọn nhầm thủ tục 'Chuyển địa chỉ trụ sở' dẫn đến phải làm thủ tục chốt thuế chuyển quận/tỉnh không cần thiết.
- [!] Cập nhật trên ĐKKD nhưng quên cập nhật trên hệ thống hóa đơn điện tử, gây sai lệch thông tin hóa đơn đầu ra cho khách hàng.
- [!] Quên khắc lại con dấu khi mặt dấu cũ có khắc tên đơn vị hành chính đã bị giải thể/sáp nhập.

### Checklist đầu ra bắt buộc
- [ ] Thông báo cập nhật thông tin đăng ký doanh nghiệp do thay đổi địa giới hành chính.
- [ ] Bảng đối chiếu địa chỉ cũ - địa chỉ mới cho trụ sở và các đơn vị phụ thuộc.
- [ ] Checklist đồng bộ hóa đơn điện tử, chữ ký số, ngân hàng, BHXH và con dấu.
- [ ] Danh mục giấy phép con cần điều chỉnh địa chỉ hành chính.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ent-address-update-merger.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ent-address-update-merger` (Windows) hoặc `~/.gemini/config/plugins/ent-address-update-merger` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ent-address-update-merger/` vào `.agents/skills/ent-address-update-merger` hoặc `.claude/skills/ent-address-update-merger`.

### Cấu trúc tệp trong Repository
```text
ent-address-update-merger/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ent-address-update-merger/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
