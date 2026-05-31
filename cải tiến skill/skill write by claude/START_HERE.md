# START HERE — Bản đồ Pipeline 21 Bước
> Mở file này mỗi khi bắt đầu session làm việc mới.
> Cập nhật sau mỗi lần hoàn thành một skill.

---

## Dự án hiện tại

| Trường | Thông tin |
|:-------|:----------|
| **Tên chủ đề** | _(điền sau Skill 00)_ |
| **Thư mục** | `research/<tên-chủ-đề>/` |
| **Ngày bắt đầu** | _(ngày)_ |
| **Tạp chí mục tiêu** | _(điền sau Skill 07)_ |
| **Backup journal** | _(điền sau Skill 07)_ |
| **Identification strategy** | _(điền sau Skill 02)_ |
| **Headline result** | _(điền sau Skill 14)_ |

---

## Trạng thái 21 Bước

```
GIAI ĐOẠN 0 — SETUP
  ⬜ 00  Init             Khởi tạo thư mục dự án

GIAI ĐOẠN 1 — SCOUT
  ⬜ 01  Crowd Check      Đánh giá cạnh tranh ngách nghiên cứu
  ⬜ 02  ID Check         Xác định identification strategy  ⚠️ CỔNG 1
  ⬜ 03  Key Papers       Tìm và tải 5–7 bài báo nền tảng

GIAI ĐOẠN 2 — LITERATURE
  ⬜ 04  Lit Map          Bản đồ 20–30 bài, 3–4 clusters

GIAI ĐOẠN 3 — POSITION
  ⬜ 05  Autopsy          Giải phẫu sâu 3 bài báo quan trọng nhất
  ⬜ 06  Gap Finder       Tìm và xếp hạng lỗ hổng nghiên cứu
  ⬜ 07  Pitch            Đóng gói ý tưởng 12 điểm

GIAI ĐOẠN 4 — DATA
  ⬜ 08  Var Map          Lập bản đồ biến số
  ⬜ 09  Sources          Tìm nguồn data + xác nhận bắt buộc  ⚠️ VERIFICATION GATE
  ⬜ 10  Pipeline         Blueprint xử lý và ghép data
  ⬜ 11  Data Code        R script xử lý data

GIAI ĐOẠN 5 — EMPIRICS
  ⬜ 12  Estimand         Phương trình hồi quy chính thức
  ⬜ 13  Assumptions      Kiểm tra giả thuyết nhận dạng  ⚠️ CỔNG 2
  ⬜ 14  Regress          Hồi quy chính + bảng kết quả
  ⬜ 15  Robust           Kiểm định tính vững

GIAI ĐOẠN 6 — WRITER
  ⬜ 16  Intro            Viết Introduction (AER/QJE structure)
  ⬜ 17  Body             Lắp ráp thân bài đầy đủ

GIAI ĐOẠN 7 — FINALIZE
  ⬜ 18  Referee          Giả lập 3 reviewer + Defense table
  ⬜ 19  Submit           Đóng gói hồ sơ nộp bài

GIAI ĐOẠN 8 — REVISION
  ⬜ 20  R&R              Xử lý referee reports + Response letter
```

**Ký hiệu:** ⬜ Chưa làm | 🔄 Đang làm | ✅ Hoàn thành | 🔴 Cần xem lại

---

## Lần làm việc tiếp theo

**Skill cần làm:** ___
**Lệnh gọi AI:** `@skill [tên skill] — [context ngắn nếu cần]`

---

## 3 Cổng bắt buộc

| Cổng | Skill | Điều kiện vượt qua | Hậu quả nếu fail |
|:-----|:------|:-------------------|:-----------------|
| **Identification Gate** | 02 | Có strategy cụ thể + data sơ bộ accessible | Pipeline dừng — xem lại topic |
| **Data Verification Gate** | 09 | Bạn tự verify Y và X dataset thực sự accessible | Hard stop — không tự động tiếp tục |
| **Assumption Gate** | 13 | Parallel trends / F-stat / McCrary PASS | Pipeline dừng — chọn 1 trong 3 lộ trình xử lý |

---

## Quyết định then chốt đã đưa ra

| Skill | Quyết định | Ngày |
|:------|:-----------|:-----|
| — | — | — |

_(Cập nhật mỗi khi đưa ra quyết định quan trọng: chọn method, chọn journal, xác nhận headline result...)_

---

## Cảnh báo đang chờ xử lý

_(Điền nếu AI phát cờ đỏ tại bất kỳ bước nào)_

---

## Files cần có trước khi bắt đầu Skill 00

- [ ] R ≥ 4.1 đã cài
- [ ] RStudio đã cài
- [ ] Quarto đã cài
- [ ] TinyTeX đã cài (`tinytex::install_tinytex()` trong R)
- [ ] R packages đã cài (xem README.md)
- [ ] `template.docx` đặt vào `.agents/templates/`
- [ ] `apa.csl` đặt vào `.agents/templates/`

---

## Ghi chú session

| Ngày | Skill đã làm | Ghi chú / Quyết định |
|:-----|:-------------|:---------------------|
| | | |
| | | |
| | | |
