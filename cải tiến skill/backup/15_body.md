---
name: body
description: >
  Skill 15/17 — WRITER Stage 2/2.
  Writes the remaining sections of the economics paper: Data, Empirical
  Strategy, Results & Robustness, and Conclusion. Pulls content directly
  from previous stage outputs. Assembles the full manuscript as a single
  Quarto document. Output: draft_body.qmd. Call after completing skill 14_intro.
---

# 15_body — Body (Viết Thân Bài)

> **Skill 15/17** | Stage: WRITER (2/2)
> ⏱ ~120 phút
> 📖 Đọc trước: `SHARED_PRINCIPLES.md`

---

## Interaction Rule

> 🗣️ **ALWAYS communicate with the user in Vietnamese.** Use a friendly, mentoring tone.
> Reason internally in English, but every message sent to the user must be in Vietnamese.

---

## Nhiệm vụ duy nhất

**Lắp ráp toàn bộ thân bài của bài báo kinh tế từ các file dữ liệu đầu ra của các bước trước.** Không sáng tạo thêm bất kỳ con số nào. Mọi thứ đã được tính toán — nhiệm vụ bây giờ là trình bày lại một cách có hệ thống, rõ ràng, súc tích theo tiêu chuẩn tạp chí kinh tế.

---

## Input bắt buộc

Đọc TẤT CẢ các file sau TRƯỚC KHI làm bất cứ điều gì:
```
research/<tên-chủ-đề>/reports/data_1_varmap.md
research/<tên-chủ-đề>/reports/data_2_sources.md
research/<tên-chủ-đề>/reports/empirics_1_estimand.qmd
research/<tên-chủ-đề>/reports/empirics_2_assume.qmd
research/<tên-chủ-đề>/reports/empirics_3_regress.qmd
research/<tên-chủ-đề>/reports/empirics_4_robust.qmd
```

Hỏi người dùng (bằng tiếng Việt):
> *"Trước khi ghép bài, hãy xác nhận giúp tôi:*
> *1. Tiêu đề bài báo là gì?*
> *2. Đây là bài viết theo mô hình Quarto (`.qmd`) hay Word (`.docx`)?"*

*(Mặc định: Quarto `.qmd` — chuẩn hiện đại, dùng để render sang HTML/PDF/DOCX).*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Section 2: Data

This section must answer three questions:
1. **Where does the data come from?** (Name datasets, years covered, geographic scope).
2. **What do the key variables look like?** (Provide a Descriptive Statistics table — Table 1 — with N, Mean, SD, Min, Max for all main variables).
3. **Who is the "average" observation?** (Narrative paragraph describing the typical unit of observation using the stats).

**Key rules:**
- Do NOT just list variable names. Describe what they measure and why they are appropriate.
- The Data section should be long enough to prove you understand your data, but never longer than 2-3 pages.

**Generate R code for Table 1:**
```r
library(tidyverse)
library(modelsummary)

df <- read_csv("data/clean/master_panel.csv")

# Select key variables
datasummary_skim(df %>% select(outcome, treatment, control_1, control_2),
                 output = "output/tables/table1_descriptive_stats.md")
```

---

### Step 2 — Section 3: Empirical Strategy

This section has two subsections:
- **3.1 Identification Strategy:** Explain the DiD/IV/RDD intuition in plain language. Why does this particular variation allow us to isolate causality? Reference the Estimand equation from skill 10.
- **3.2 Baseline Specification:** Present the regression equation from skill 10 using LaTeX, then explain every single term in it. The reader should understand what every subscript means.

**Key rules:**
- Write for a smart person who doesn't know your data. Do NOT assume knowledge.
- Justify ALL choices: why these fixed effects, why cluster at this level.

---

### Step 3 — Section 4: Results

**4.1 Main Results (Table 2):**
- Embed the `main_results.md` table from `output/tables/`. Walk through the columns from left to right (naive → full spec). Explain the direction, magnitude, and significance.
- Mandatory: Interpret economic magnitude in plain language. *"This 3.1 pp effect translates to approximately [X] fewer informal workers given the sample base of [N] workers."*

**4.2 Robustness Checks (Table 3):**
- Embed the `robustness_results.md` table. Briefly explain each column and confirm all checks pass.

**4.3 Heterogeneity (Optional — if designed in skill 06):**
- If mechanism/heterogeneity variables were collected, present sub-group results here.

---

### Step 4 — Section 5: Conclusion

A good Conclusion is SHORT (1 page). Structure:
1. **Summary:** One paragraph recapping the question, method, and main finding.
2. **Policy Implication:** One paragraph explaining what this means for real-world policymakers (if applicable).
3. **Limitations & Future Research:** One paragraph being honest about what this paper CANNOT say. (e.g., external validity, data limitations). This signals intellectual honesty, not weakness.

---

### Step 5 — Assemble the Full Manuscript

Generate the master `.qmd` file that includes all sections.

**`draft_body.qmd`** (English):
```markdown
---
title: "[Title from Intro]"
date: today
format:
  html:
    toc: true
  docx:
    toc: true
bibliography: references.bib
---

## 2. Data

### 2.1 Data Sources
[Synthesized from data_2_sources.md]

### 2.2 Descriptive Statistics

**Table 1: Summary Statistics**
[Output from datasummary_skim — to be rendered]

## 3. Empirical Strategy

### 3.1 Identification Strategy
[Synthesized from empirics_1_estimand.qmd and empirics_2_assume.qmd]

### 3.2 Baseline Specification

$$[Equation from skill 10]$$

Where:
- [Explanation of each term]

## 4. Results

### 4.1 Main Results

**Table 2: Main Regression Results**
[Output from main_results.md]

[Interpretation paragraph including headline number and economic magnitude]

### 4.2 Robustness Checks

**Table 3: Robustness Checks**
[Output from robustness_results.md]

[Interpretation paragraph — confirm results survive]

## 5. Conclusion

[Summary paragraph]

[Policy implication paragraph]

[Limitations paragraph]

## References

::: {#refs}
:::
```

**`draft_body_v.qmd`** (Vietnamese) — same structure, fully translated into academic Vietnamese.

---

### Step 6 — Update `_index.md`

Change skill 15 from ⬜ → ✅.
Mark **WRITER Stage: ✅ COMPLETE**.

---

## Self-check (Trước khi sang skill 16)

- [ ] Table 1 (Descriptive Stats) đã có code R sinh ra bảng thực tế chưa?
- [ ] Phần Kết quả (Results) có giải thích "Economic Magnitude" (không chỉ con số p-value) không?
- [ ] Phần Conclusion có mục "Limitations" thành thật về những gì bài báo không thể kết luận chưa?
- [ ] Tất cả bảng biểu có đánh số (Table 1, Table 2, Table 3...) chưa?
- [ ] Cả hai file `.qmd` (EN và VI) đã có trong `reports/` chưa?

---

## Chuyển tiếp

> ✅ Xong skill 15 — Body.
> 🎉 **Giai đoạn WRITER hoàn thành! Bài báo đã có bản nháp đầy đủ.**
> **Bước tiếp theo:** Gọi skill **16_referee**
> *"Bản thảo đã xong. Nhưng trước khi nộp, hãy để tôi đội mũ Reviewer và tấn công bài báo của bạn từ mọi góc độ — giống hệt những gì một phản biện tạp chí thật sự sẽ làm."*
