# Econ Research AI — 18 Bước từ Ý tưởng đến Tạp chí Quốc tế
> skillVersion00 | Dành cho: NCS kinh tế, giảng viên trẻ, Early Career Researchers

---

## Bắt đầu nhanh

```
1. Đọc START_HERE.md để xem bản đồ 18 bước
2. Gọi skill 00_crowd với chủ đề của bạn
3. Làm theo hướng dẫn "Tiếp theo" cuối mỗi skill
4. Kiểm tra self-check trước khi sang bước mới
```

> ⚠️ **Quy tắc quan trọng nhất:** Không bỏ qua bước — mỗi skill nhận input từ bước trước. 
> Nếu muốn bỏ qua, hỏi AI lý do và được xác nhận trước.

---

## Bản đồ 18 Skills

```
GIAI ĐOẠN 1 — SCOUT (Khảo sát) ─────────────────── 00 → 01 → 02
GIAI ĐOẠN 2 — POSITION (Định vị) ───────────────── 03 → 04 → 05
GIAI ĐOẠN 3 — DATA (Dữ liệu) ───────────────────── 06 → 07 → 08 → 09
GIAI ĐOẠN 4 — EMPIRICS (Thực nghiệm) ───────────── 10 → 11 → 12 → 13
GIAI ĐOẠN 5 — WRITER (Viết) ────────────────────── 14 → 15
GIAI ĐOẠN 6 — FINALIZE (Hoàn thiện) ────────────── 16 → 17
```

---

## Danh sách 18 Skills

| # | Skill | Gọi khi | Thời gian |
|:--|:------|:--------|:----------|
| 00 | **Crowd Check** | Có chủ đề mới, muốn biết cạnh tranh | ~45 phút |
| 01 | **ID Check** | Sau 00, cần xác nhận có thể nghiên cứu nhân quả | ~60 phút |
| 02 | **Key Papers** | Sau 01, cần tìm bài nền tảng | ~60 phút |
| 03 | **Autopsy** | Sau 02, cần đọc sâu 3 bài chính | ~90 phút |
| 04 | **Gap Finder** | Sau 03, cần tìm lỗ hổng cụ thể | ~60 phút |
| 05 | **Pitch** | Sau 04, cần đóng gói ý tưởng | ~60 phút |
| 06 | **Var Map** | Sau 05, cần xác định biến số cần | ~45 phút |
| 07 | **Sources** | Sau 06, cần biết tải dữ liệu ở đâu | ~60 phút |
| 08 | **Pipeline** | Sau 07, cần thiết kế quy trình xử lý | ~45 phút |
| 09 | **Data Code** | Sau 08, cần có code chạy được | ~90 phút |
| 10 | **Estimand** | Sau 09 (có dataset), cần phát biểu chính xác | ~45 phút |
| 11 | **Assumptions** | Sau 10, cần kiểm tra giả thuyết nhận dạng | ~90 phút |
| 12 | **Regress** | Sau 11, cần chạy hồi quy và xuất bảng | ~90 phút |
| 13 | **Robust** | Sau 12, cần kiểm định tính vững | ~90 phút |
| 14 | **Intro** | Sau 13, cần viết Introduction | ~60 phút |
| 15 | **Full Draft** | Sau 14, cần viết toàn bộ bản thảo | ~120 phút |
| 16 | **Referee** | Sau 15, cần giả lập phản biện | ~60 phút |
| 17 | **Submit Pack** | Sau 16, sẵn sàng nộp bài | ~45 phút |

**Tổng:** ~19 giờ làm việc tập trung (phân bổ qua 8–12 tuần)

---

## Cấu trúc thư mục của bạn

```
research/<tên-chủ-đề>/
├── _index.md          ← Mở file này để biết đang ở bước nào
├── references.bib
├── pdf/               ← Key Papers PDF (tải tự động ở skill 02)
├── data/
│   ├── raw/           ← ⛔ KHÔNG SỬA FILE Ở ĐÂY
│   ├── clean/
│   └── final/
├── code/              ← Scripts (tạo ở skill 09, 12, 13)
├── output/
│   ├── tables/
│   └── figures/
└── reports/           ← Toàn bộ output của 18 skills
    ├── scout_1_crowd.md
    ├── scout_2_id.md
    ├── ...
    └── final_submit_check.md
```

---

## Câu hỏi thường gặp

**Q: Tôi có thể bỏ qua bước nào không?**
A: Hỏi AI — một số bước có thể rút gọn nếu bạn đã có sẵn (ví dụ: đã có dataset → rút ngắn 06–09), nhưng không được bỏ qua 00–05 và 10–11.

**Q: Tôi đang ở bước nào rồi?**
A: Mở `research/<tên-chủ-đề>/_index.md` — có checklist trạng thái từng bước.

**Q: Bị kẹt ở bước nào thì sao?**
A: Nói với AI: "Tôi đang ở skill [số], bị kẹt ở [vấn đề]". AI sẽ giúp ngay trong context của skill đó.

**Q: Output tiếng Anh hay tiếng Việt?**
A: Luôn có cả 2. File `.md` là tiếng Anh, file `_v.md` là tiếng Việt.

---

## ⚙️ Hệ thống 18 Skill hoạt động như thế nào? (Quản lý ngữ cảnh)

Chia nhỏ dự án thành 18 bước mang lại sự dễ dàng, nhưng dễ dẫn đến rủi ro "AI quên mất mình đang làm gì" (mất ngữ cảnh). Để giải quyết triệt để vấn đề này, hệ thống được thiết kế với **3 cơ sở hạ tầng cốt lõi** hoạt động ngầm:

### 1. File `_index.md` (Bộ não trung tâm của mỗi dự án)
- **Vấn đề:** AI của skill 15 làm sao biết skill 01 đã chọn phương pháp gì?
- **Giải pháp:** Khi bạn chạy skill 00, AI sẽ tạo ra một file tên là `_index.md` trong thư mục dự án của bạn (ví dụ: `research/minimum-wage-vn/_index.md`). 
- **Cách hoạt động:** Sau khi hoàn thành mỗi skill, AI được lập trình **bắt buộc** phải mở file `_index.md` này ra để tick ✅ hoàn thành và ghi chú lại các quyết định quan trọng (như: dùng phương pháp DiD, nhắm tạp chí JDE). Nhờ vậy, ngữ cảnh được truyền đi xuyên suốt 18 bước.

### 2. File `SHARED_PRINCIPLES.md` (Hiến pháp của AI)
- **Vai trò:** Đây là bộ quy tắc gốc mà **cả 18 con AI (18 skills) đều phải đọc và tuân thủ** trước khi nói chuyện với bạn.
- **Nội dung chính:**
  - Quy tắc bất di bất dịch: *Identification first* (Không chứng minh được nhân quả thì phải dừng lại).
  - Quy tắc lưu file: Định dạng tên file, tiền tố (`scout_`, `position_`), và bắt buộc phải xuất 2 ngôn ngữ (Anh/Việt).
  - Các cờ đỏ (Red Flags): Chỉ ra chính xác khi nào AI phải cảnh báo bạn dừng dự án lại (VD: không có dữ liệu, phương pháp sai).

### 3. File `START_HERE.md` (Bản đồ dành cho User)
- **Vai trò:** Đây là file **dành riêng cho bạn (người dùng)**, không phải cho AI.
- **Cách dùng:** Mỗi khi bạn mở máy lên làm việc (bắt đầu một session mới), hãy mở file `START_HERE.md` ra. Nó cung cấp cho bạn một cái nhìn toàn cảnh (Bird's-eye view) về toàn bộ 18 bước, bạn đang đứng ở đâu, và hôm nay bạn cần gọi lệnh gì tiếp theo.

---

## 🆘 Cần hỗ trợ?

- Đọc lại `SHARED_PRINCIPLES.md` nếu bạn muốn hiểu cách AI đang ngầm đánh giá dự án của bạn.
- Mở `START_HERE.md` để xem tổng quan bản đồ đường đi.
