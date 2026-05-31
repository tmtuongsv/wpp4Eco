---
name: body
skill_number: "17/20"
stage: WRITER (2/2)
description: >
  Skill 17/20 — WRITER Stage 2/2.
  Assembles the full manuscript body: Data, Empirical Strategy,
  Results & Robustness, Conclusion. Pulls directly from previous
  stage outputs. Produces a single Quarto document renderable to
  HTML, Word, and PDF.
  Output: draft_body.qmd + _v.qmd.
  Call after Skill 16 (Intro).
dependencies:
  - reports/data_1_varmap.md
  - reports/data_2_sources.md
  - reports/empirics_1_estimand.qmd
  - reports/empirics_2_assume.qmd
  - reports/empirics_3_regress.qmd
  - reports/empirics_4_robust.qmd
  - reports/draft_intro.qmd
next_skill: "18_referee"
---

# Skill 17 — Body (Viết Thân Bài)

> **Skill 17/20** | Stage: WRITER (2/2)
> ⏱ ~120 phút

---

## Nhiệm vụ duy nhất

**Lắp ráp toàn bộ thân bài từ các file output của các bước trước.** Không sáng tạo thêm số liệu — chỉ trình bày lại có hệ thống, súc tích, theo tiêu chuẩn tạp chí kinh tế.

---

## Input bắt buộc

Đọc TẤT CẢ:
```
reports/data_1_varmap.md
reports/data_2_sources.md
reports/empirics_1_estimand.qmd
reports/empirics_2_assume.qmd
reports/empirics_3_regress.qmd
reports/empirics_4_robust.qmd
```

Hỏi người dùng:
> *"Trước khi ghép bài, xác nhận:*
> *1. Tiêu đề chính thức của bài báo là gì?*
> *2. Bài này có thêm phần Institutional Background / Context không? (Nếu nghiên cứu ở một bối cảnh cụ thể như chính sách VN, nên có phần này trước Empirical Strategy.)"*

---

## Core Logic (AI Reasoning in English)

### Step 1 — Section 2: Data

Answer three questions clearly:
1. Where does the data come from? (Dataset names, years, geography)
2. What do key variables look like? (Descriptive statistics — Table 1)
3. Who is the "average" observation? (1 narrative paragraph)

Generate R code for Table 1 (descriptive statistics):

```r
library(tidyverse)
library(modelsummary)

df <- read_csv("data/clean/master_panel.csv", show_col_types = FALSE)

datasummary_skim(
  df |> select(outcome, treatment, control_1, control_2),
  output = "output/tables/table1_descriptive_stats.md"
)

datasummary_skim(
  df |> select(outcome, treatment, control_1, control_2),
  output = "output/tables/table1_descriptive_stats.docx"
)
```

**Data section rules:**
- Do NOT just list variable names. Describe what they measure and why appropriate.
- Target length: 2–3 pages (not more).

### Step 2 — Section 3: Empirical Strategy

Two subsections:
- **3.1 Identification Strategy:** DiD/IV/RDD intuition in plain language.
  Why does this specific variation isolate causality?
- **3.2 Baseline Specification:** Present LaTeX equation from Skill 12.
  Explain every symbol. Justify FE choices and clustering level.

Rule: Write for a smart reader who doesn't know your data.
Justify ALL choices. Do not assume knowledge.

### Step 3 — Section 4: Results

**4.1 Main Results:**
- Reference Table 2 (from Skill 14).
- Walk through columns (1) → (4): explain what changes and why.
- Economic magnitude interpretation is MANDATORY.
- Template: "The coefficient in column (4) implies that [plain language interpretation including percentage magnitude relative to baseline mean]."

**4.2 Robustness Checks:**
- Reference Table 3 (from Skill 15).
- One sentence per check: what it tests and whether it passes.

**4.3 Heterogeneity (if applicable):**
- Only if mechanism/heterogeneity variables were included in Skill 08.

### Step 4 — Section 5: Conclusion

Keep to ONE PAGE. Structure:
1. **Summary (1 paragraph):** Question → Method → Main finding.
2. **Policy Implication (1 paragraph):** Who should act, what should change, why this evidence matters.
3. **Limitations & Future Research (1 paragraph):** Be honest about what this paper CANNOT conclude. External validity? Short-run only? Specific context?

### Step 5 — Generate Output Files

**`reports/draft_body.qmd`** (English — standard YAML header from AGENTS.md):
````markdown
---
[Standard YAML header — lang: en, with bibliography and csl fields]
title: "[Paper Title]"
---

## 2. Data

### 2.1 Data Sources and Institutional Context
[Synthesized from data_2_sources.md — describe datasets and relevant policy context]

### 2.2 Variable Definitions
[Synthesized from data_1_varmap.md — describe key variables]

### 2.3 Descriptive Statistics

**Table 1: Summary Statistics**

```{r}
#| echo: false
#| message: false
library(tidyverse)
library(modelsummary)
df <- read_csv("../data/clean/master_panel.csv")
datasummary_skim(df |> select(outcome, treatment, control_1, control_2))
```

[1 paragraph describing the "average" observation using the stats]

## 3. Empirical Strategy

### 3.1 Identification Strategy
[Synthesized from empirics_1_estimand.qmd and empirics_2_assume.qmd —
plain language explanation of identification intuition]

### 3.2 Baseline Specification

$$[LaTeX equation from Skill 12]$$

[Explanation of every symbol in the equation]

[Justification of fixed effects and clustering choice]

## 4. Results

### 4.1 Main Results

**Table 2: Main Regression Results**

```{r}
#| echo: false
#| message: false
# Table rendered from output/tables/main_results.md
# (Or use knitr::kable or gt to render inline)
```

[Paragraph: walk through columns 1→4, then interpret Column (4) economic magnitude]

### 4.2 Robustness Checks

**Table 3: Robustness Checks**

```{r}
#| echo: false
#| message: false
# Table rendered from output/tables/robustness_results.md
```

[1 sentence per check — confirm all pass]

## 5. Conclusion

[Summary paragraph: question → method → finding]

[Policy implication paragraph]

[Limitations paragraph: external validity, data constraints, short-run vs long-run]

## References

::: {#refs}
:::
````

**`reports/draft_body_v.qmd`** (Vietnamese) — same structure, fully translated.

### Step 6 — Update _index.md
- Change Skill 17 from ⬜ → ✅.
- Mark **WRITER Stage: COMPLETE**.

---

## Interaction Protocol

**STEP C — PRESENT & CONFIRM:**
```
📄 Bản nháp thân bài đã được lắp ráp:

✅ Section 2 — Data ([N] trang)
✅ Section 3 — Empirical Strategy ([N] trang)
✅ Section 4 — Results (Table 2 + Table 3 + interpretation)
✅ Section 5 — Conclusion (1 trang, có phần Limitations)

📊 Code R cho Table 1 (descriptive stats) đã được nhúng vào .qmd

⚠️ Bạn cần chạy: Quarto Render để xem bản hoàn chỉnh
   Command: quarto render reports/draft_body.qmd

Bạn có muốn điều chỉnh phần nào không?
```

**STEP D — COMMIT & HANDOFF:**
> *"✅ Xong Skill 17 — Body. 🎉 Giai đoạn WRITER hoàn thành! Bài báo đã có bản nháp đầy đủ.*
> *Bước tiếp theo: **Skill 18 — Referee** — tôi sẽ đội mũ 3 reviewer và tấn công bài báo của bạn."*

---

## Self-check
- [ ] Table 1 (descriptive stats) has R code generating it from real data?
- [ ] Economic magnitude interpretation in Section 4.1?
- [ ] Conclusion has a Limitations paragraph?
- [ ] All tables numbered sequentially (Table 1, 2, 3)?
- [ ] References section uses `{#refs}` Quarto syntax?
- [ ] Cả hai .qmd files đã lưu vào `reports/`?
