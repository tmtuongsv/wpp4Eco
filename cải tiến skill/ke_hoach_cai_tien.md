# Kế hoạch Cải tiến Bộ Skill — Econ Research AI System
> Phiên bản: 2.0 | Cập nhật: 2026-05-23
> Mục tiêu: Chia nhỏ 6 skill thành micro-steps, dễ dùng hơn cho người mới
> **Ngôn ngữ xử lý dữ liệu: R (tidyverse/fixest/modelsummary). Định dạng dữ liệu: CSV.**
> **Trạng thái: ✅ TẤT CẢ 18 SKILLS ĐÃ HOÀN THÀNH (skillVersion00)**

---

## 1. Vấn đề hiện tại

### Điểm đau của người dùng mới
| Vấn đề | Biểu hiện |
|:-------|:----------|
| **Bước quá dài** | Mỗi skill xử lý 5–8 nhiệm vụ trong 1 lần → người dùng bị choáng |
| **Không biết mình đang ở đâu** | `_index.md` cập nhật nhưng không đủ granular |
| **Thiếu checkpoint trung gian** | Làm sai từ bước 2 → hỏng cả downstream |
| **Context quá nhiều** | SKILL.md dài 300+ dòng → AI mất focus vào cuối |
| **Không có ví dụ cụ thể** | Template trống → người dùng không biết điền gì |

---

## 2. Nguyên tắc thiết kế lại

> **1 micro-step = 1 giờ làm việc tập trung**

- Mỗi micro-step có **1 input rõ ràng** và **1 output có thể kiểm tra được**
- Mỗi micro-step có **ví dụ cụ thể** (điền sẵn cho topic mẫu)
- Kết thúc mỗi micro-step có **câu hỏi kiểm tra** (self-check)
- AI **chỉ làm đúng 1 việc** trong mỗi micro-step → output quality cao hơn

---

## 3. Sơ đồ Micro-steps mới (18 bước từ 6 skill)

```
GIAI ĐOẠN 1 — SCOUT (3 micro-steps)
├── 1.1 Crowd Check        — Đánh giá cạnh tranh ngách
├── 1.2 ID Strategy Check  — Xác định identification strategy khả thi  
└── 1.3 Key Papers         — Tìm và tải 5-7 bài nền tảng

GIAI ĐOẠN 2 — POSITION (3 micro-steps)
├── 2.1 Paper Autopsy      — Giải phẫu từng Key Paper
├── 2.2 Gap Finder         — Phân loại và đánh giá lỗ hổng
└── 2.3 Pitch Builder      — Đóng gói ý tưởng 12 items

GIAI ĐOẠN 3 — DATA (4 micro-steps)
├── 3.1 Variable Map       — Xác định biến treatment/outcome/control
├── 3.2 Source Finder      — Tìm nguồn dữ liệu + hướng dẫn download
├── 3.3 Pipeline Design    — Vẽ sơ đồ raw → final
└── 3.4 Code Generator     — Viết scripts xử lý dữ liệu

GIAI ĐOẠN 4 — EMPIRICS (4 micro-steps)
├── 4.1 Estimand Clarify   — Phát biểu chính xác causal question
├── 4.2 Assumption Audit   — Kiểm tra từng assumption của strategy
├── 4.3 Regression Code    — Viết code hồi quy chính + tables
└── 4.4 Robustness Suite   — Thiết kế và chạy robustness checks

GIAI ĐOẠN 5 — WRITER (2 micro-steps)
├── 5.1 Introduction Draft — Viết intro theo 5 yếu tố AER
└── 5.2 Full Draft         — Viết các phần còn lại

GIAI ĐOẠN 6 — FINALIZE (2 micro-steps)
├── 6.1 Referee Simulation — Giả lập 3 referee + defense strategy
└── 6.2 Submission Package — Cover letter + highlights + checklist
```

---

## 4. Chi tiết từng Micro-step mới

---

### GIAI ĐOẠN 1 — SCOUT

#### 📍 Micro-step 1.1 — Crowd Check
**Mục tiêu:** Biết ngách này đông hay vắng, nên đi tiếp không.

**Input:** Chủ đề nghiên cứu (1–2 câu mô tả)

**AI làm gì:**
1. Đánh giá mức độ cạnh tranh (Red/Orange/Blue Ocean)
2. Liệt kê 3–5 nhóm/tác giả chủ chốt
3. Kiểm tra AER/QJE/JPE có bài trong 2 năm gần đây không
4. Đánh giá xu hướng (Rising/Stable/Declining)

**Output:** `scout_1_crowd_check.md` — 1 trang A4

**Self-check:**
- [ ] Tôi biết ngách này là Red/Orange/Blue Ocean chưa?
- [ ] Tôi biết ai đang là "ông chủ" của ngách này chưa?
- [ ] Tôi quyết định GO/CAUTION/NO-GO chưa?

**Ví dụ mẫu (topic: Minimum wage & employment, Vietnam):**
```
Competition: Orange Ocean
- Quốc tế: Dube (2010), Cengiz (2019) đã làm rất sâu tại Mỹ
- Việt Nam: Chỉ có 3-4 bài Scopus (Nguyen 2020, Tran 2022) → OPPORTUNITY
- Trend: Rising (policy relevance cao sau tăng lương tối thiểu 2024)
Verdict: CAUTION → Đi tiếp nếu có context VN độc đáo
```

---

#### 📍 Micro-step 1.2 — ID Strategy Check
**Mục tiêu:** Xác định có identification strategy khả thi không — đây là điều kiện sống còn.

**Input:** Kết quả 1.1 (chủ đề + verdict CAUTION/GO)

**AI làm gì:**
1. Phát biểu câu hỏi nhân quả cụ thể
2. Chẩn đoán nguồn endogeneity
3. Đề xuất strategy khả thi nhất (DiD/IV/RDD/Matching...)
4. Đánh giá data requirement
5. Verdict: 🟢 / 🟡 / 🔴

**Output:** `scout_2_id_check.md` — 1 trang A4

**Self-check:**
- [ ] Câu hỏi nhân quả của tôi đã cụ thể chưa? ("X có tác động đến Y không?")
- [ ] Tôi biết endogeneity đến từ đâu chưa?
- [ ] Có ít nhất 1 strategy khả thi chưa?

**Cờ đỏ — Dừng ngay nếu:**
- 🔴 Không tìm được natural experiment / valid instrument
- 🔴 Dữ liệu cần không thể tiếp cận
- 🔴 Câu hỏi chỉ là correlational, không phải causal

---

#### 📍 Micro-step 1.3 — Key Papers
**Mục tiêu:** Có 5–7 bài nền tảng, đọc được, và tải về.

**Input:** Kết quả 1.2 (strategy đã chọn)

**AI làm gì:**
1. Tìm 5–7 bài phù hợp nhất (1 survey + 1 seminal + methodology + recent)
2. Mô tả từng bài: vai trò, identification, điểm mạnh/yếu
3. Thêm vào `references.bib`
4. Tải PDF open-access về `pdf/`

**Output:** `scout_3_key_papers.md` + `references.bib` (updated) + files trong `pdf/`

**Self-check:**
- [ ] Tôi đã có ít nhất 1 survey paper chưa?
- [ ] Tôi hiểu identification của từng bài chưa?
- [ ] `references.bib` đã có đủ entries chưa?

---

### GIAI ĐOẠN 2 — POSITION

#### 📍 Micro-step 2.1 — Paper Autopsy
**Mục tiêu:** Hiểu thật sâu từng Key Paper — không phải đọc lướt.

**Input:** 3 Key Papers từ 1.3 (do người dùng chỉ định)

**AI làm gì (cho từng paper):**
1. Research question chính là gì?
2. Identification strategy + key assumptions
3. Dữ liệu: loại, phạm vi, hạn chế
4. Kết quả chính
5. **Limitations và Future Research** — trích dẫn trực tiếp

**Output:** `position_1_autopsy.md`

**Self-check:**
- [ ] Tôi có thể giải thích "intuition" của identification mỗi bài không?
- [ ] Tôi biết hạn chế thật sự của từng bài không?
- [ ] Tôi thấy "khoảng trống" nào chưa?

---

#### 📍 Micro-step 2.2 — Gap Finder
**Mục tiêu:** Tìm ra lỗ hổng cụ thể, phân loại, và đánh giá khả thi.

**Input:** `position_1_autopsy.md`

**AI làm gì:**
1. Phân tích cross-paper: điểm giao nhau, mâu thuẫn, khoảng chưa khám phá
2. Phân loại lỗ hổng: Extension / Mechanism / Heterogeneity / Methodological
3. Đánh giá từng gap: 🟢 Quick win / 🟡 Medium / 🔴 High risk
4. **Xếp hạng ưu tiên** và lý do

**Output:** `position_2_gaps.md`

**Self-check:**
- [ ] Gap tôi chọn có identification path rõ ràng không?
- [ ] Gap có dữ liệu khả thi không?
- [ ] Tôi có thể trả lời "Compared to what?" chưa?

---

#### 📍 Micro-step 2.3 — Pitch Builder
**Mục tiêu:** Đóng gói ý tưởng thành tài liệu pitch ~1200 chữ, đủ để thuyết phục advisor.

**Input:** Gap đã chọn từ 2.2

**AI làm gì:**
- Hướng dẫn điền đủ 12 items (gợi ý trước, người dùng chỉnh)
- Xuất pitch document song ngữ

**Output:** `position_3_pitch.md` + `position_3_pitch_v.md`

**Self-check:**
- [ ] Advisor đọc pitch có hiểu contribution ngay không?
- [ ] Identification strategy có được giải thích đủ không?
- [ ] JEL codes đã chọn chưa?

---

### GIAI ĐOẠN 3 — DATA

#### 📍 Micro-step 3.1 — Variable Map
**Mục tiêu:** Biết chính xác cần biến gì, từ nguồn nào, định nghĩa thế nào.

**Input:** `position_3_pitch.md`

**AI làm gì:**
- Tạo bảng biến số đầy đủ: Treatment / Outcome / Controls / Instruments / ID vars
- Cho mỗi biến: định nghĩa, đơn vị, nguồn, ghi chú

**Output:** `data_1_variable_map.md`

**Self-check:**
- [ ] Mọi biến đều có nguồn cụ thể chưa?
- [ ] Treatment variable được định nghĩa chính xác chưa?
- [ ] Instrument (nếu IV) có tên nguồn cụ thể chưa?

---

#### 📍 Micro-step 3.2 — Source Finder
**Mục tiêu:** Biết chính xác tải dữ liệu ở đâu, như thế nào.

**Input:** `data_1_variable_map.md`

**AI làm gì:**
- Liệt kê nguồn dữ liệu với URL / API cụ thể
- Hướng dẫn download từng bước
- Ghi chú về phiên bản, năm, hạn chế truy cập

**Output:** `data_2_sources.md`

**Self-check:**
- [ ] Tôi có thể download tất cả dữ liệu cần trong 1 tuần không?
- [ ] Có dữ liệu nào cần xin phép / mua không?

---

#### 📍 Micro-step 3.3 — Pipeline Design
**Mục tiêu:** Vẽ rõ flow từ raw → final dataset trước khi viết code.

**Input:** `data_2_sources.md`

**AI làm gì:**
- Thiết kế sơ đồ pipeline có thứ tự
- Xác định unit of observation
- Xác định cấu trúc panel / cross-section
- Xác định sample selection criteria

**Output:** `data_3_pipeline.md`

**Self-check:**
- [ ] Tôi biết unit of observation là gì chưa?
- [ ] Mỗi bước pipeline có input/output rõ ràng chưa?

---

#### 📍 Micro-step 3.4 — Code Generator
**Mục tiêu:** Có R scripts chạy được cho toàn bộ pipeline.

**Ngôn ngữ:** R (tidyverse, dplyr, haven nếu cần đọc file khác định dạng)
**Định dạng dữ liệu:** Tất cả dữ liệu lưu dưới dạng `.csv`

**Input:** `data_3_pipeline.md`

**AI làm gì:**
- Viết đầy đủ: `01_data_cleaning.R` (làm sạch từng dataset)
- Ghép data theo `left_join` hoặc `inner_join` (không dùng Stata merge)
- Xuất master dataset là `master_panel.csv` vào `data/clean/`
- Viết codebook tự động từ variable map

**Output:** `code/01_data_cleaning.R` + `data_4_code_explanation.md`

**Self-check:**
- [ ] `01_data_cleaning.R` chạy từ đầu đến cuối không lỗi chưa?
- [ ] Mỗi quyết định drop/recode đều có comment `#` giải thích chưa?
- [ ] Raw data (file CSV gốc) không bị sửa trực tiếp chưa?
- [ ] File cuối xuất ra là `data/clean/master_panel.csv` chưa?

---

### GIAI ĐOẠN 4 — EMPIRICS

#### 📍 Micro-step 4.1 — Estimand Clarify
**Mục tiêu:** Phát biểu chính xác estimand và counterfactual — tránh regression vô hướng.

**Input:** `position_3_pitch.md` + final dataset

**AI làm gì:**
- Phát biểu: Estimand (ATE/ATT/LATE?), Counterfactual, Formal model (phương trình)
- Liệt kê đầy đủ threats to identification

**Output:** `empirics_1_estimand.qmd`

---

#### 📍 Micro-step 4.2 — Assumption Audit
**Mục tiêu:** Kiểm tra từng assumption — có code kiểm định đính kèm.

**Input:** `empirics_1_estimand.qmd`

**AI làm gì (tùy strategy):**
- DiD: Parallel trends (event study + F-test) + no anticipation
- IV: Relevance (F-stat) + exclusion restriction argument
- RDD: Density test + covariate smoothness
- Matching: Overlap check + balance table

**Output:** `empirics_2_assumptions.qmd` + code kiểm định

**Self-check:**
- [ ] Parallel trends (nếu DiD) đã test visual + formal chưa?
- [ ] F-stat > 10 (nếu IV) chưa?
- [ ] McCrary test (nếu RDD) chưa?

---

#### 📍 Micro-step 4.3 — Regression Code
**Mục tiêu:** Có code hồi quy chính và bảng kết quả publication-quality.

**Input:** `empirics_2_assumptions.qmd` + dataset

**AI làm gì:**
- Viết code hồi quy đủ 3 cột (baseline → controls → full FE)
- Xuất bảng LaTeX/CSV từ code (không nhập tay)
- Viết đoạn interpret kết quả (economic magnitude)

**Output:** `code/03_main_regressions.do` + `output/tables/` + `empirics_3_results.qmd`

---

#### 📍 Micro-step 4.4 — Robustness Suite
**Mục tiêu:** Có đủ robustness checks để phòng thủ referee.

**Input:** `empirics_3_results.qmd`

**AI làm gì:**
- Alternative specs (controls, FE, sample, bandwidth)
- Placebo test
- Sensitivity analysis (Oster 2019, e-value)
- Visualizations: event study, RD plot, coefficient plot

**Output:** `code/04_robustness.do` + `empirics_4_robustness.qmd`

---

### GIAI ĐOẠN 5 — WRITER

#### 📍 Micro-step 5.1 — Introduction Draft
**Mục tiêu:** Introduction đủ mạnh để editor không desk-reject.

**Input:** Toàn bộ output GĐ1-4

**AI làm gì:**
- Viết đủ 5 yếu tố AER: Hook → Question → Contribution → Identification → Findings
- Đảm bảo contribution rõ ràng trong trang đầu tiên
- Economic magnitude cụ thể

**Output:** `draft_intro.qmd` + `draft_intro_v.qmd`

**Self-check (nghiêm khắc):**
- [ ] Sau khi đọc trang 1, reader biết: câu hỏi, approach, contribution, kết quả chính chưa?
- [ ] Có "This paper contributes to X strand by..." chưa?
- [ ] Economic magnitude có trong Findings paragraph chưa?

---

#### 📍 Micro-step 5.2 — Full Draft
**Mục tiêu:** Bản thảo hoàn chỉnh tất cả các phần.

**Input:** `draft_intro.qmd` + empirics outputs

**AI làm gì:**
- Viết tuần tự: Literature → Context → Data → Method → Results → Robustness → Conclusion
- Ghép tất cả vào 1 file Quarto duy nhất

**Output:** `draft_full.qmd` + `draft_full_v.qmd`

---

### GIAI ĐOẠN 6 — FINALIZE

#### 📍 Micro-step 6.1 — Referee Simulation
**Mục tiêu:** Giả lập phản biện để vá lỗ hổng trước khi nộp.

**Input:** `draft_full.qmd`

**AI làm gì:**
- Referee #1 (Econometrician): tấn công identification
- Referee #2 (Field Expert): tấn công contribution + literature
- Referee #3 (Editor): tấn công clarity + fit
- Tổng hợp defense strategy table
- Patch bản thảo theo defense strategy

**Output:** `final_referee_shield.md` + `draft_full.qmd` (patched)

---

#### 📍 Micro-step 6.2 — Submission Package
**Mục tiêu:** Có đầy đủ mọi thứ để nhấn Submit.

**Input:** `draft_full.qmd` (patched) + thông tin tạp chí

**AI làm gì:**
- Finalize manuscript: format, JEL codes, keywords, abstract
- Cover letter
- Research highlights
- Pre-submission checklist

**Output:** `final_manuscript.qmd` + `final_cover_letter.qmd` + `final_submission_check.md`

---

## 5. Cải tiến UX: Lệnh ngắn gọn hơn

### Mapping lệnh cũ → mới

| Lệnh cũ | Lệnh mới | Ghi chú |
|:--------|:---------|:--------|
| `/niche_check <topic>` | `/scout1 <topic>` | Chỉ crowd check |
| _(không có)_ | `/scout2` | ID strategy check riêng |
| _(không có)_ | `/scout3` | Key papers riêng |
| `/gap_map` | `/position1` + `/position2` | Tách autopsy và gap-finding |
| `/pitch` | `/position3` | Giữ nguyên chức năng |
| `/data_plan` | `/data1` → `/data4` | Tách 4 micro-steps |
| `/strategy` | `/empirics1` + `/empirics2` | Tách estimand và assumption |
| `/results` | `/empirics3` + `/empirics4` | Tách regression và robustness |
| `/draft <phần>` | `/write1` (intro) + `/write2` (full) | Intro luôn làm trước |
| `/finalize` + `/referee_shield` + ... | `/finalize1` + `/finalize2` | Gộp finalize + submission |

---

## 6. Cải tiến Onboarding

### File mới: `START_HERE.md`
Tạo file hướng dẫn bắt đầu đơn giản nhất có thể:

```markdown
# Bắt đầu từ đây — 3 bước

## Bước 1: Nói với AI chủ đề của bạn
> "Tôi muốn nghiên cứu về [chủ đề]. Hãy chạy /scout1"

## Bước 2: Làm theo hướng dẫn từng bước
> Mỗi bước AI sẽ nói "Bước tiếp theo: [lệnh]"
> Không cần nhớ lệnh — chỉ cần làm theo

## Bước 3: Kiểm tra self-check trước khi sang bước mới
> Mỗi bước có checklist nhỏ — tick đủ mới qua
```

---

## 7. Ví dụ mẫu điền sẵn

### Cần tạo: `examples/` folder với topic mẫu
Mỗi micro-step có 1 ví dụ điền sẵn cho topic chuẩn:

**Topic mẫu A:** "Tác động tăng lương tối thiểu đến việc làm — Việt Nam"
**Topic mẫu B:** "CBDC và hành vi gửi tiết kiệm ngân hàng"

Mỗi ví dụ giúp người dùng hiểu output trông như thế nào → giảm anxiety khi dùng lần đầu.

---

## 8. Lộ trình thực hiện cải tiến

| Giai đoạn | Thời gian | Việc cần làm |
|:----------|:----------|:-------------|
| **Phase 1** | Tuần 1–2 | Viết lại GĐ1 (Scout) thành 3 micro-steps, test với 2 NCS hiện tại |
| **Phase 2** | Tuần 3–4 | Viết lại GĐ2 (Position) thành 3 micro-steps |
| **Phase 3** | Tháng 2 | Viết lại GĐ3–4 (Data + Empirics) |
| **Phase 4** | Tháng 2–3 | Viết lại GĐ5–6 (Writer + Finalize) |
| **Phase 5** | Tháng 3 | Tạo examples/, viết START_HERE.md, test toàn pipeline |
| **Phase 6** | Tháng 3+ | Dùng bộ skill mới cho Cohort 1 |

---

## 9. Next Actions — Cập nhật Trạng thái

> **✅ Toàn bộ 18 skills đã được triển khai trong `skillVersion00/`**

### Trạng thái từng giai đoạn
| Giai đoạn | Skills | Trạng thái |
|:----------|:-------|:-----------|
| SCOUT | 00, 01, 02 | ✅ Hoàn thành |
| POSITION | 03, 04, 05 | ✅ Hoàn thành |
| DATA (R/CSV) | 06, 07, 08, 09 | ✅ Hoàn thành |
| EMPIRICS (R/fixest) | 10, 11, 12, 13 | ✅ Hoàn thành |
| WRITER (Quarto) | 14, 15 | ✅ Hoàn thành |
| FINALIZE | 16, 17 | ✅ Hoàn thành |

### Việc cần làm tiếp
- [ ] Test toàn pipeline với 2 NCS hiện tại (bắt đầu từ skill 00)
- [ ] Thu thập feedback, điều chỉnh nếu cần
- [ ] Tạo `examples/` folder với topic mẫu (minimum wage VN)
- [ ] Đánh giá khả năng nâng cấp lên `skillVersion01` sau khi test
