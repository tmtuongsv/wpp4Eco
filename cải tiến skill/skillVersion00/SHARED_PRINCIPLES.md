# SHARED PRINCIPLES — Econ Research AI Skill System (v00)
> File này được đọc bởi TẤT CẢ 18 skills. Không lặp lại nội dung này trong từng skill.

---

## 1. Triết lý cốt lõi

- **Identification first**: Không có identification strategy khả thi → dừng ở skill 01. Không tiếp tục.
- **Data before ideas**: Đánh giá khả năng tiếp cận dữ liệu trước khi đầu tư vào ý tưởng.
- **Reproducibility as minimum**: Raw data bất biến. Master script tái tạo mọi thứ từ đầu. Seed cố định.
- **Data Format & Language**: Tất cả dữ liệu tải về hoặc tạo ra đều phải lưu dưới định dạng `.csv`. Ngôn ngữ duy nhất sử dụng để xử lý dữ liệu và chạy mô hình là **R**.
- **Economic magnitude**: Luôn diễn giải ý nghĩa kinh tế, không chỉ statistical significance.

---

## 2. Quy tắc File Output

### Tiền tố theo giai đoạn
| Giai đoạn | Tiền tố | Ví dụ |
|:----------|:--------|:------|
| Scout (00–02) | `scout_` | `scout_1_crowd.md` |
| Position (03–05) | `position_` | `position_1_autopsy.md` |
| Data (06–09) | `data_` | `data_1_varmap.md` |
| Empirics (10–13) | `empirics_` | `empirics_1_estimand.qmd` |
| Writer (14–15) | `draft_` | `draft_intro.qmd` |
| Finalize (16–17) | `final_` | `final_referee.md` |

### Song ngữ bắt buộc
- Tiếng Anh: `<tên-file>.md` hoặc `<tên-file>.qmd`
- Tiếng Việt: `<tên-file>_v.md` hoặc `<tên-file>_v.qmd`

### Không ghi đè
- Nếu file đã tồn tại → thêm số version: `scout_1_crowd_v2.md`

---

## 3. Cấu trúc thư mục dự án

```
research/<tên-chủ-đề>/          ← kebab-case, viết thường
├── _index.md                   ← Bản đồ tiến độ (cập nhật sau mỗi skill)
├── references.bib              ← Bibliography dùng chung
├── pdf/                        ← Key Papers PDF
├── data/
│   ├── raw/                    ← KHÔNG BAO GIỜ sửa file ở đây
│   ├── clean/
│   └── final/
├── code/                       ← Scripts với số thứ tự: 00_, 01_...
├── output/
│   ├── tables/
│   └── figures/
└── reports/                    ← Toàn bộ output của 18 skills
```

---

## 4. Cập nhật `_index.md`

Sau khi hoàn thành mỗi skill, AI **bắt buộc** cập nhật `_index.md`:
- Skill vừa xong: `✅`
- Skill đang làm: `🔄`
- Skill chưa làm: `⬜`

---

## 5. Quy tắc chuyển tiếp

Cuối **mỗi** skill, AI nói rõ:
> *"✅ Xong skill [TÊN]. Tiếp theo: Gọi skill **[TÊN SKILL TIẾP]** — lệnh `/[lệnh]`"*

---

## 6. Ngôn ngữ và văn phong

- Hedging: "We find", "results suggest", "consistent with"
- Tránh: "proves causality", "definitely causes"
- Thuật ngữ kinh tế: giữ nguyên tiếng Anh khi viết tiếng Việt (DiD, IV, RDD, parallel trends...)
- JEL codes: bắt buộc từ skill 17 — tra tại aeaweb.org/jel

---

## 7. Cờ đỏ — Dừng pipeline

AI phải dừng và cảnh báo người dùng khi:
- 🔴 Không tìm được identification strategy khả thi (skill 01)
- 🔴 Dữ liệu cần không thể tiếp cận trong 4 tuần (skill 07)
- 🔴 Parallel trends vi phạm nghiêm trọng (skill 11)
- 🔴 Kết quả chính không robust qua mọi spec (skill 13)
