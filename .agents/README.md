# Econ Research AI — Từ Ý Tưởng đến Tạp Chí Quốc Tế
### Hệ thống 21 Skill cho Nghiên cứu sinh Kinh tế

> Phiên bản: v01 | Nền tảng: Antigravity 2.0 | Ngôn ngữ: Tiếng Việt (giao tiếp) + English (suy luận)

---

## Hệ thống này là gì?

Một bộ 21 skill file được thiết kế để chạy trên **Antigravity 2.0** (Google) — nền tảng AI agent. Mỗi skill là một bước trong quy trình nghiên cứu kinh tế định lượng, từ lúc chọn topic đến lúc nộp bài cho tạp chí quốc tế.

AI đảm nhiệm phần nặng (generate nháp, viết code, đánh giá literature). Người dùng đưa ra các quyết định then chốt, xác nhận từng bước, và chạy code R thực tế trên máy tính của mình.

**Đối tượng:** Nghiên cứu sinh kinh tế năm 1–2, chưa có research question rõ ràng, muốn có quy trình có hệ thống từ đầu đến cuối.

**Thời gian:** ~19 giờ làm việc với AI, phân bổ trong 3–6 tháng (không tính thời gian thu thập data và chạy mô hình thực tế).

---

## Yêu cầu trước khi bắt đầu

### Phần mềm cần cài đặt

| Phần mềm | Mục đích | Link |
|:---------|:---------|:-----|
| **R** (≥ 4.1) | Chạy toàn bộ code phân tích | https://cran.r-project.org |
| **RStudio** | IDE để viết và chạy R | https://posit.co/download/rstudio-desktop |
| **Quarto** | Render file .qmd sang HTML/Word/PDF | https://quarto.org/docs/get-started |
| **LaTeX** (TinyTeX) | Render PDF từ Quarto | Cài trong R: `install.packages("tinytex"); tinytex::install_tinytex()` |

### R Packages cần cài

Chạy lệnh sau trong R Console một lần duy nhất:

```r
install.packages(c(
  "tidyverse",    # Data manipulation
  "fixest",       # Fixed effects regression (feols)
  "modelsummary", # Publication-ready tables
  "DescTools",    # Winsorize
  "did",          # Callaway-Sant'Anna DiD
  "rddensity",    # RDD density test
  "cobalt",       # Covariate balance plots
  "haven"         # Read .dta Stata files if needed
))
```

### File template cần chuẩn bị

Trước khi bắt đầu Skill 00, chuẩn bị 2 file sau và đặt vào `.agents/templates/`:

| File | Mục đích | Cách lấy |
|:-----|:---------|:---------|
| `template.docx` | Định dạng Word cho Quarto render | Tải tại: https://quarto.org/docs/output-formats/ms-word-templates.html |
| `apa.csl` | Citation style APA | Tải tại: https://www.zotero.org/styles/apa |

---

## Cấu trúc thư mục hệ thống

```
.agents/
├── AGENTS.md                   ← File gốc — AI đọc trước khi chạy bất kỳ skill nào
├── skills/
│   ├── 00_init.md
│   ├── 01_crowd.md
│   ├── 02_id-check.md
│   ├── 03_papers.md
│   ├── 04_lit-map.md
│   ├── 05_autopsy.md
│   ├── 06_gap.md
│   ├── 07_pitch.md
│   ├── 08_varmap.md
│   ├── 09_sources.md
│   ├── 10_pipeline.md
│   ├── 11_code.md
│   ├── 12_estimand.md
│   ├── 13_assume.md
│   ├── 14_regress.md
│   ├── 15_robust.md
│   ├── 16_intro.md
│   ├── 17_body.md
│   ├── 18_referee.md
│   ├── 19_submit.md
│   └── 20_rr.md
└── templates/
    ├── template.docx
    └── apa.csl
```

---

## Triển khai trên Antigravity 2.0

### Bước 1 — Thiết lập Agent

1. Mở Antigravity 2.0 tại: [URL nền tảng]
2. Tạo một Agent mới
3. Upload toàn bộ thư mục `.agents/` vào Agent
4. `AGENTS.md` sẽ tự động được đọc là context chính của Agent
5. Các skill file trong `.agents/skills/` sẽ được gọi khi cần

### Bước 2 — Bắt đầu dự án mới

Gọi Skill 00 bằng cách nhắn tin cho Agent:
```
@skill 00_init — Tôi muốn nghiên cứu [mô tả topic 1–3 câu]
```

### Bước 3 — Làm theo hướng dẫn

Cuối mỗi skill, AI sẽ thông báo skill tiếp theo. Làm theo thứ tự, không bỏ qua bước nào.

---

## Bản đồ 21 Skills

```
GIAI ĐOẠN 0 — SETUP
  00  Init              Khởi tạo thư mục dự án                      ~10 phút

GIAI ĐOẠN 1 — SCOUT
  01  Crowd Check       Đánh giá cạnh tranh ngách nghiên cứu         ~45 phút
  02  ID Check          Xác định identification strategy ← CỔNG QUAN TRỌNG NHẤT
  03  Key Papers        Tìm và tải 5–7 bài báo nền tảng              ~60 phút

GIAI ĐOẠN 2 — LITERATURE
  04  Literature Map    Xây dựng bản đồ 20–30 bài, 3–4 clusters      ~60 phút

GIAI ĐOẠN 3 — POSITION
  05  Autopsy           Giải phẫu sâu 3 bài báo quan trọng nhất      ~90 phút
  06  Gap Finder        Tìm và xếp hạng lỗ hổng nghiên cứu           ~60 phút
  07  Pitch             Đóng gói ý tưởng thành 12-item Pitch          ~60 phút

GIAI ĐOẠN 4 — DATA
  08  Var Map           Lập bản đồ tất cả biến số cần thiết           ~45 phút
  09  Sources           Tìm nguồn data + xác nhận bắt buộc           ~60 phút
  10  Pipeline          Thiết kế blueprint xử lý và ghép data         ~45 phút
  11  Data Code         Viết R script xử lý data hoàn chỉnh           ~90 phút

GIAI ĐOẠN 5 — EMPIRICS
  12  Estimand          Phát biểu phương trình hồi quy chính xác      ~45 phút
  13  Assumptions       Kiểm tra giả thuyết nhận dạng ← CỔNG THỨ 2
  14  Regress           Chạy hồi quy chính + xuất bảng chuẩn tạp chí ~90 phút
  15  Robust            Kiểm định tính vững (placebo, alt. sample)    ~90 phút

GIAI ĐOẠN 6 — WRITER
  16  Intro             Viết Introduction theo cấu trúc AER/QJE       ~90 phút
  17  Body              Lắp ráp thân bài đầy đủ                       ~120 phút

GIAI ĐOẠN 7 — FINALIZE
  18  Referee           Giả lập 3 reviewer + Defense Strategy Table   ~90 phút
  19  Submit            Đóng gói hồ sơ nộp bài                        ~60 phút

GIAI ĐOẠN 8 — REVISION
  20  R&R               Xử lý referee reports thật + Response letter  ~120 phút
```

**Tổng thời gian với AI: ~19 giờ**
**Thời gian thực tế hoàn thành: 3–6 tháng** (tùy tốc độ thu thập data và feedback từ advisor)

---

## Quy tắc quan trọng nhất

### 1. Không bỏ qua bước

Mỗi skill nhận input từ bước trước. Nếu muốn bỏ qua, hỏi AI lý do và được xác nhận trước khi làm.

**Ngoại lệ duy nhất:** Nếu bạn đã có sẵn dataset → có thể rút gọn Skills 08–11, nhưng vẫn phải tạo `data_1_varmap.md` và `data_2_sources.md` tối thiểu để các bước sau đọc được.

### 2. Hai cổng bắt buộc

| Cổng | Ở đâu | Điều kiện vượt qua |
|:-----|:------|:-------------------|
| **Identification Gate** | Skill 02 | Phải có identification strategy cụ thể + data preliminarily accessible |
| **Assumption Gate** | Skill 13 | Parallel trends / F-stat / McCrary test phải PASS |

Nếu không qua được một trong hai cổng, pipeline dừng lại cho đến khi vấn đề được giải quyết.

### 3. Xác nhận bắt buộc ở Skill 09

Trước khi pipeline chuyển sang thiết kế data pipeline (Skill 10), người dùng PHẢI tự verify rằng dataset cho Y và X là thực sự có thể tiếp cận được. AI không thể làm thay bước này.

### 4. Ngôn ngữ

- AI giao tiếp với người dùng bằng **tiếng Việt**
- AI suy luận nội bộ bằng **tiếng Anh**
- Thuật ngữ kinh tế lượng giữ nguyên tiếng Anh (DiD, IV, RDD, parallel trends...)
- Mọi output đều có **hai phiên bản**: tiếng Anh (`.md` / `.qmd`) và tiếng Việt (`_v.md` / `_v.qmd`)

### 5. Render file .qmd

Để render file `.qmd` thành HTML, Word, hoặc PDF:

```bash
# HTML
quarto render reports/draft_body.qmd --to html

# Word
quarto render reports/draft_body.qmd --to docx

# PDF (cần TinyTeX)
quarto render reports/draft_body.qmd --to pdf
```

Hoặc dùng nút **Render** trong RStudio (nếu có Quarto extension).

---

## Cấu trúc thư mục của từng dự án

Skill 00 tự động tạo cấu trúc này:

```
research/<tên-topic>/
├── AGENTS.md                       ← Copy từ .agents/
├── _index.md                       ← Bản đồ tiến độ (cập nhật sau mỗi skill)
├── template.docx                   ← Copy từ .agents/templates/
├── apa.csl                         ← Copy từ .agents/templates/
├── references.bib                  ← Tự động append ở Skills 03, 04
├── pdf/                            ← PDF key papers (tải ở Skill 03)
├── data/
│   ├── raw/                        ← ⛔ KHÔNG BAO GIỜ sửa file ở đây
│   ├── clean/                      ← Output của Skill 11
│   └── final/
├── code/
│   ├── 01_data_cleaning.R          ← Skill 11
│   ├── 02_assumptions.R            ← Skill 13
│   ├── 03_regression.R             ← Skill 14
│   └── 04_robustness.R             ← Skill 15
├── output/
│   ├── tables/                     ← .md và .docx tables
│   └── figures/                    ← .png plots
└── reports/                        ← Toàn bộ output của 21 skills
    ├── setup_index.md
    ├── scout_1_crowd.md + _v.md
    ├── scout_2_id.md + _v.md
    ├── scout_3_papers.md + _v.md
    ├── lit_1_map.md + _v.md
    ├── position_1_autopsy.md + _v.md
    ├── position_2_gaps.md + _v.md
    ├── position_3_pitch.md + _v.md
    ├── data_1_varmap.md + _v.md
    ├── data_2_sources.md + _v.md
    ├── data_3_pipeline.md + _v.md
    ├── data_4_code.md + _v.md
    ├── empirics_1_estimand.qmd + _v.qmd
    ├── empirics_2_assume.qmd + _v.qmd
    ├── empirics_3_regress.qmd + _v.qmd
    ├── empirics_4_robust.qmd + _v.qmd
    ├── draft_intro.qmd + _v.qmd
    ├── draft_body.qmd + _v.qmd
    ├── final_referee_shield.md + _v.md
    ├── final_manuscript.qmd
    ├── final_cover_letter.md
    ├── final_submission_check.md
    ├── revision_1_response.md + _v.md
    └── revision_2_action_list.md + _v.md
```

---

## Câu hỏi thường gặp

**Q: Tôi đang ở bước nào?**
Mở `research/<topic>/_index.md` — file này liệt kê trạng thái ⬜/🔄/✅ của cả 21 bước.

**Q: Tôi có thể bỏ qua bước nào không?**
Hỏi AI. Một số bước có thể rút gọn (ví dụ: đã có dataset → rút ngắn 08–11), nhưng KHÔNG bỏ qua Skills 00–02 và 12–13.

**Q: Bị kẹt ở bước nào thì làm gì?**
Nói với AI: *"Tôi đang ở Skill [số], bị kẹt ở [vấn đề]."* AI sẽ giúp trong context của skill đó.

**Q: Tại sao phải dùng R, không dùng Python hay Stata?**
Hệ thống này được chuẩn hóa trên R vì `fixest` + `modelsummary` là stack mạnh nhất cho kinh tế lượng ứng dụng hiện tại, và Quarto tích hợp tốt nhất với R cho việc render báo cáo.

**Q: AI có thể hallucinate citations không?**
Có. Vì vậy Skill 03 và 04 có bước **mandatory verification** — AI phải xác minh từng paper trước khi trình bày. Nhưng người dùng vẫn nên tự check lại DOI của các bài quan trọng nhất.

**Q: Tại sao có hai phiên bản file (EN + VI)?**
Phiên bản tiếng Anh là bản làm việc chính và là bản nộp cho tạp chí. Phiên bản tiếng Việt giúp NCS đọc và giải thích kết quả, và có thể dùng để trình bày với advisor hoặc seminar nội bộ.

**Q: Parallel trends fail phải làm gì?**
Skill 13 cung cấp 3 lộ trình cụ thể: (1) thêm unit-specific time trends, (2) thay control group, (3) pivot sang Synthetic Control. AI sẽ hướng dẫn chi tiết.

**Q: Bài bị Reject phải làm gì?**
Gọi Skill 20 (R&R). Skill này xử lý cả trường hợp R&R lẫn Reject-và-nộp-lại-tạp-chí-khác.

---

## Thiết kế hệ thống

Hệ thống hoạt động dựa trên 3 cơ sở hạ tầng:

**1. `AGENTS.md` — Hiến pháp của Agent**
Đây là file context chính mà Antigravity 2.0 tự động đọc. Nó định nghĩa: quy tắc ngôn ngữ (tiếng Việt với user, tiếng Anh cho reasoning), triết lý cốt lõi (identification first), interaction protocol (Generate → Confirm → Commit), và tất cả các stop conditions. Tất cả 21 skills tuân theo file này.

**2. `_index.md` — Bộ nhớ của dự án**
Được tạo ở Skill 00 và cập nhật sau mỗi skill. Lưu trạng thái tiến độ, các quyết định then chốt (identification strategy, target journal, headline result), và các cảnh báo đang chờ xử lý. Khi bắt đầu session mới, AI đọc file này để lấy lại context.

**3. Dependency Chain**
Mỗi skill chỉ chạy khi các file input từ bước trước đã có. Nếu thiếu → AI dừng và thông báo. Điều này đảm bảo pipeline không bị "nhảy cóc" và mất context.

---

## Lưu ý pháp lý và học thuật

- Toàn bộ nội dung nghiên cứu (research question, identification strategy, kết quả) là của người dùng. AI chỉ là công cụ hỗ trợ.
- Người dùng chịu trách nhiệm về tính chính xác của citations và data sources.
- Các file `.R` do AI generate cần được người dùng chạy, kiểm tra, và xác nhận trước khi báo cáo kết quả.
- AI không thể thay thế advisor — đặc biệt ở các quyết định về identification strategy, target journal, và interpretation kết quả.
