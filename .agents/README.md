# Econ Research Skill System — Hệ thống Kỹ năng Nghiên cứu Kinh tế

Bộ công cụ AI hỗ trợ Early Career Researchers (ECR) trong kinh tế học đi từ ý tưởng đến bài báo quốc tế, qua 6 giai đoạn có cấu trúc rõ ràng — từ khảo sát ngách đến nộp tạp chí.

---

## Bắt đầu nhanh

```
1. Đọc workflow.md TRƯỚC — hiểu pipeline, quy ước, cấu trúc thư mục
2. Gọi skill 01-econ-scout
3. Dùng lệnh /niche_check <chủ đề của bạn>
4. Làm theo hướng dẫn "Chuyển tiếp" ở cuối mỗi giai đoạn
5. Kiểm tra _index.md bất cứ lúc nào để biết mình đang ở đâu
```

> ⚠️ Mỗi skill từ GĐ2 trở đi kiểm tra input từ giai đoạn trước. Đừng bỏ qua giai đoạn nếu không có lý do — xem `workflow.md` Mục 7 cho tình huống đặc biệt.

---

## Các Skill

| # | Skill | Vai trò | Input cần có | Lệnh chính |
|:--|:------|:--------|:-------------|:-----------|
| 01 | econ-scout | Trinh sát viên | _(không cần)_ | `/niche_check` |
| 02 | econ-position | Chiến lược gia | `scout_niche_check.md` + `pdf/` | `/gap_map` · `/pitch` |
| 03 | econ-data | Kỹ sư dữ liệu | `position_pitch.md` | `/data_plan` |
| 04 | econ-empirics | Chuyên gia kinh tế lượng | `data_plan.md` + dataset | `/strategy` · `/results` |
| 05 | econ-writer | Biên tập viên kinh tế | `empirics_results.qmd` | `/draft <phần>` |
| 06 | econ-finalize | Tổng biên tập | `draft_*.qmd` | `/finalize` · `/referee_shield` · `/cover_letter` · `/highlights` · `/submission_check` |

---

## Cấu trúc thư mục

```
/
├── README.md
├── workflow.md                   ← Đọc trước khi bắt đầu
├── 01-econ-scout.md
├── 02-econ-position.md
├── 03-econ-data.md
├── 04-econ-empirics.md
├── 05-econ-writer.md
└── 06-econ-finalize.md

research/                         ← Tự động tạo khi chạy /niche_check
└── <tên-chủ-đề>/
    ├── _index.md                 ← Bản đồ tiến độ dự án
    ├── references.bib            ← Bibliography dùng chung
    ├── pdf/                      ← PDF Key Papers
    ├── data/                     ← raw/ · clean/ · final/
    ├── code/                     ← Scripts Stata/R/Python
    ├── output/                   ← tables/ · figures/
    └── reports/                  ← Toàn bộ output (tiền tố theo giai đoạn)
```

---

## Điểm khác biệt so với bộ skill Toán học

| Khía cạnh | Bộ skill Toán | Bộ skill Kinh tế |
|:----------|:-------------|:-----------------|
| GĐ3 | Research Prototype (tái tạo code) | Econ Data (thu thập & xử lý dữ liệu) |
| GĐ4 | Research Writer (viết bản thảo) | Econ Empirics (chiến lược nhận dạng + chạy mô hình) |
| GĐ5 | Research Deepdive (chứng minh toán học) | Econ Writer (viết bản thảo theo chuẩn AER) |
| GĐ6 — Referee | Review Shield (3 loại reviewer chung) | Referee Shield (Econometrician / Field expert / Editor) |
| Cấu trúc bài | IMRAD | Intro-Context-Data-Method-Results-Robustness-Conclusion |
| Trọng tâm | Tính chặt chẽ toán học | Identification strategy + Economic magnitude |
| Output code | Tái tạo kết quả | Data pipeline + Regression tables |
| Thư mục thêm | _(không có)_ | `data/` · `code/` · `output/` |
| Mã phân loại | _(không có)_ | JEL codes (bắt buộc) |

---

## Nguyên tắc thiết kế

| Nguyên tắc | Chi tiết |
|:-----------|:---------|
| Song ngữ | Mọi output có bản tiếng Anh (`.md`/`.qmd`) và tiếng Việt (`_v`) |
| Tiền tố theo giai đoạn | `scout_` · `position_` · `data_` · `empirics_` · `draft_` · `final_` |
| Identification first | Không có identification strategy khả thi → dừng từ GĐ1 |
| Reproducibility | Raw data bất biến · Master script · Seed cố định |
| Không ghi đè | File cũ luôn giữ lại — thêm số version |
| Bibliography dùng chung | Một file `references.bib` cho toàn dự án |
| Kiểm tra input | Mỗi skill xác nhận file từ giai đoạn trước trước khi thực thi |
| JEL codes bắt buộc | Thiếu JEL → không được index trong EconLit |
